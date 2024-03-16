From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: ssm-agent installed by default on Amazon Images
Date: Sat, 16 Mar 2024 07:01:48 +0000
Message-ID: <222637.c2001881796@nixpkgs.nixlore.dev>
In-Reply-To: <222637@nixpkgs.nixlore.dev>
References: <222637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222637#issuecomment-2001881796
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, does SSM agent work correctly inside NixOS?
It seems at startup SSM tries to run some tests and bootstrap, but fails. Excerpt from `/var/log/amazon/ssm/amazon-ssm-agent.log`:
```
"runtimeStatus": {                                                                                                                                                                                                                                                                           
  "aws:runShellScript": {                                                                                                                                                                                                                                                                    
    "status": "Failed",                                                                                                                                                                                                                                                                      
    "code": 127,                                                                                                                                                                                                                                                                             
    "name": "aws:runShellScript",                                                                                                                                                                                                                                                            
    "output": "\n----------ERROR-------\nsh: line 1: /var/lib/amazon/ssm/i-0a19eaa44cdc5988d/document/orchestration/5fd87533-dbde-4f6f-b55e-688a9883eb32/awsrunShellScript/0.awsrunShellScript/_script.sh: cannot execute: required file not found\nfailed to run commands: exit status 127",
    "startDateTime": "2024-03-16T06:50:13.719Z",                                                                                                                                                                                                                                             
    "endDateTime": "2024-03-16T06:50:13.804Z",                                                                                                                                                                                                                                               
    "outputS3BucketName": "imagepipeline-logs",                                                                                                                                                                                                                                              
    "outputS3KeyPrefix": "imagepipelineprefix/nixos-rebuild/1.0.0/1/wf-75bb3cd2-783c-4a85-971e-3eb40187d962/ApplyBuildComponents/5fd87533-dbde-4f6f-b55e-688a9883eb32/i-0a19eaa44cdc5988d/awsrunShellScript",                                                                                
    "stepName": "0.awsrunShellScript",                                                                                                                                                                                                                                                       
    "standardOutput": "",                                                                                                                                                                                                                                                                    
    "standardError": "sh: line 1: /var/lib/amazon/ssm/i-0a19eaa44cdc5988d/document/orchestration/5fd87533-dbde-4f6f-b55e-688a9883eb32/awsrunShellScript/0.awsrunShellScript/_script.sh: cannot execute: required file not found\nfailed to run commands: exit status 127"                    
  }                                                                                                                                                                                                                                                                                          
}                                                                                                                                                                                                                                                                                            
```
Here is the bash script itself, which AWS SSM uploads to agent: [script.sh.txt](https://github.com/NixOS/nixpkgs/files/14622723/script.sh.txt).

It tries to install [AWSTOE](https://docs.aws.amazon.com/imagebuilder/latest/userguide/toe-get-started.html), which is required for EC2 Image Builder. Maybe it's not mandatory for SSM agent to operate in other use cases. Apparently, the failure prevents from running Image Builder pipeline in my case.
