From: "michaelCTS" <michaelCTS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: Example of how to use surf-display
Date: Mon, 18 Sep 2023 08:07:29 +0000
Message-ID: <255839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255839
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

It's not immediately clear how to use `services.xserver.desktopManager.surf-display`. After enabling, if one logs in as a use with that desktop session, one is immediately logged out.
The original PR is here and doesn't provide an example #65860

https://github.com/NixOS/nixpkgs/assets/132582212/50d36edd-07d3-417e-91c0-d250590f3f97

configuration.nix
```nix
{ pkgs, ... }:                                  
{                                               
                                                
  users.users.user = {                          
    isNormalUser = true;                        
    extraGroups = [ "wheel" ];                  
    initialPassword = "";                       
    home = "/home/user";                        
  };                                            
                                                
                                                
  environment.systemPackages = with pkgs; [     
    alacritty                                   
    firefox                                     
    curl                                        
  ];                                            
                                                
  programs.git.enable = true;                   
  services = {                                  
    qemuGuest.enable = true;                    
                                                
    xserver = {                                 
      enable = true;                            
                                                
      desktopManager.surf-display.enable = true;
      displayManager = {                        
          autoLogin.enable = true;              
          autoLogin.user = "user";              
      };                                        
    };                                          
  };                                            
                                                
}                                               
```
## Proposal

Make it clear that the `services.xserver.desktopManager.surf-display.defaultWwwUri` is mandatory.

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255839
