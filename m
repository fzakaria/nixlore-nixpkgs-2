From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: black screen with Proton and NVIDIA in some games
Date: Wed, 03 Aug 2022 07:52:30 +0000
Message-ID: <184963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184963
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Black screen when playing some games via Proton with errors like:
```
The NVIDIA driver was unable to open 'libnvidia-glvkspirv.so.515.57'.  This library is required at run time.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Open steam via terminal
2. Try to open Battlefield V
3. Open Origin with a black screen waiting for login and nvidia errors mentions in steam logs

Note that I only have a few games to test at the moment, and I get this behavior only at Battlefield V.

I have tested with multiple Proton versions (including GloriousEggroll) and the versions that can open the game get the same messages at log.

Relevant parts of my config:
```
...
  hardware = {                                                                                                                                           
    xpadneo = { enable = true; };                                                                                                                        
    enableRedistributableFirmware = true;                                                                                                                
    sane = { enable = true; };                                                                                                                           
    steam-hardware = { enable = true; };                                                                                                                 
    opengl = {                                                                                                                                           
      enable = true;                                                                                                                                     
      driSupport32Bit = true;                                                                                          
    };                                                                                                                                                   
  };
  
  programs = {
    steam = {                                                                                                                                            
      enable = true;                                                                                                                                     
      remotePlay = { openFirewall = true; };                                                                                                             
    }; 
  };

  boot.blacklistedKernelModules = [ "k10temp" "i2c_nvidia_gpu" ];                                                                                        
  services.xserver.videoDrivers = [ "nvidia" ];                                                                                                          
  hardware.nvidia.modesetting.enable = true;                                                                                                             
  hardware.nvidia.powerManagement.enable = true; 
...
```
### Expected behavior

Game open and display graphics.

### Screenshots

N/A

### Additional context

Full log at https://gist.github.com/bryanasdev000/01635cd79c0bddeb4d4d61faa7288556

### Notify maintainers

@jagajaga @jonringer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.15, NixOS, 22.11 (Raccoon), 22.11.20220731.5857574`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `""`
 - channels(user): `""`
 - nixpkgs: `/etc/nix/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/184963
