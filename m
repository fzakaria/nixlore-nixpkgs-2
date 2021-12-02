From: "Lithimlin" <Lithimlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hedgedoc: hedgedoc-pre-start: Permission denied
Date: Thu, 02 Dec 2021 12:14:20 +0000
Message-ID: <148268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148268
X-GitHub-Login: Lithimlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This is most likely not a bug but a configuration error on my side as I expect this issue would have popped up already otherwise.

When trying to setup Hedgedoc, I get the following error in my journald:

```console
Dec 02 12:59:47 hedgedoc systemd[1]: Starting HedgeDoc Service...
Dec 02 12:59:47 hedgedoc systemd[30646]: hedgedoc.service: Changing to the requested working directory failed: Permission denied
Dec 02 12:59:47 hedgedoc systemd[30646]: hedgedoc.service: Failed at step CHDIR spawning /nix/store/va0vj4dq73zv3jmv3nmjk7z638cnzf45-unit-script-hedgedoc-pre-start/bin/hedgedoc-pre-start: Permission denied
Dec 02 12:59:47 hedgedoc systemd[1]: hedgedoc.service: Control process exited, code=exited, status=200/CHDIR
Dec 02 12:59:47 hedgedoc systemd[1]: hedgedoc.service: Failed with result 'exit-code'.
Dec 02 12:59:47 hedgedoc systemd[1]: Failed to start HedgeDoc Service.
```
As of now I have been unable to find the issue here.
The way I understand it, there shouldn't be an issue with the permissions here, though do correct me if I'm wrong.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Integrate the `hedgedoc.nix` file below
2. run `journalctl -eu hedgedoc`

### Expected behavior
There are no missing permissions to run the `hedgedoc-pre-start` script

### Additional context
`hedgedoc.nix` file:
```nix
{ pkgs, lib, config,... }:                                                      
{                                                                                  
  services.hedgedoc = {                                                            
    enable = true;                                                              
    workDir = "/data/hedgedoc";                                                 
                                                                                
    configuration = {                                                           
      host = "localhost";                                                       
      port = 3000;                                                              
                                                                                
      db = {                                                                    
        host = "localhost";                                                     
        database = "hedgedoc";                                                     
        username = "hedgedoc-user";                                             
        port = 5432;                                                            
        dialect = "postgres";                                                   
      };                                                                        
    };                                                                          
  };                                                                            
                                                                                
  services.postgresql = {                                                       
    enable = true;                                                              
    ensureDatabases = [ "hedgedoc" ];                                           
    ensureUsers = [                                                             
      { name = "hedgedoc-user";                                                 
        ensurePermissions."DATABASE hedgedoc" = "ALL PRIVILEGES";               
      }                                                                         
    ];                                                                          
  };                                                                            
                                                                                
  networking.firewall.allowedTCPPorts = [];                                     
}   
```

### Notify maintainers
@WilliButz @Ma27 @globin 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.80, NixOS, 21.05.4394.2553aee74fe (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.05.4394.2553aee74fe"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
N/A

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148268
