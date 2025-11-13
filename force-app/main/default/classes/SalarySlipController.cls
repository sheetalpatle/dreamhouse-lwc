public class SalarySlipController {
     public Id recordId {get; set;}
     public Employee__c employee {get; set;}
   
              
    public SalarySlipController(){
        recordId = ApexPages.currentPage().getParameters().get('id');
              if (recordId != null) {
                  employee = [SELECT Id, Name, Salary__c FROM Employee__c WHERE Id = :recordId];
              }
    }
}