From: "sjdwhiting" <sjdwhiting@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: filebeat: missing modules
Date: Thu, 16 Mar 2023 21:10:43 +0000
Message-ID: <168067.c1472745167@nixpkgs.nixlore.dev>
In-Reply-To: <168067@nixpkgs.nixlore.dev>
References: <168067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168067#issuecomment-1472745167
X-GitHub-Login: sjdwhiting
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bbenno, did you ever get this working? I'm running into the same issue. 

`ERROR        [modules]        fileset/modules.go:142        Not loading modules. Module directory not found: /nix/store/nngfglk033yqxfmcxscbhcs46j24xhhn-filebeat-7.17.4/bin/module`

### Configuration.nix
``` 
      modules = {
         auditd = {
           log = {
             enabled = true;
             var.path  = [ "/var/log/audit/audit.log*" ];
           };
         };
         nginx = {
           access = {
             enabled = true;
             var.paths = [ "/path/to/log/nginx/access.log*" ];
           };
           error = {
             enabled = true;
             var.paths = [ "/path/to/log/nginx/error.log*" ];
           };
         };
       };
```
