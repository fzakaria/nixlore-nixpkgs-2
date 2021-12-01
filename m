From: "alsvartr" <alsvartr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdm crash on 21.11
Date: Wed, 01 Dec 2021 22:11:09 +0000
Message-ID: <148207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148207
X-GitHub-Login: alsvartr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GDM crashes after switching to 21.11 (no problems on 21.05) on boot and restart.
Interesting part of log:
```
(WW) xf86CloseConsole: KDSETMODE failed: Operation not permitted               
(WW) xf86CloseConsole: VT_SETMODE failed: Operation not permitted              
(WW) xf86CloseConsole: VT_ACTIVATE failed: Operation not permitted             
(EE) Server terminated with error (1). Closing log file.                       
```
Just like in https://github.com/NixOS/nixpkgs/issues/24172

Problem is solved by setting
`systemd.targets."multi-user".conflicts = [ "getty@tty1.service" ];`

Additional info:
```
~ » nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                                  alsvartr@aske 
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.2-xanmod1-tt, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.333823.96b4157790f, nixos-unstable-22.05pre333986.73369f8d086"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Related configuration:
```
  services.xserver = {
    desktopManager.gnome.enable = true;
    displayManager.gdm.enable = true;
  };

  boot = {
    kernelModules = [ "kvm-intel" "acpi_call" "thinkpad_acpi fan_control=1 software_mute=0" ];
  };

  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    nvidiaPersistenced = true;
    modesetting.enable = true;

    prime = {
      offload.enable = true;
      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:1:0:0";
    };
  };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148207
