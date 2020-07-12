From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: switch to specialisation does not work
Date: Sun, 12 Jul 2020 12:45:26 +0000
Message-ID: <92999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92999
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I created a specialisation, which should run with nouveau instead of nvidia. When I switch to the specialisation, nothing happens. If I run `/run/current-system/specialisation/nouveau/bin/switch-to-configuration boot ` and reboot, the changes do not seem to be in effect, as nvidia drivers are loaded nouveau is not.



**To Reproduce**
Steps to reproduce the behavior:
1. `/run/current-system/specialisation/nouveau/bin/switch-to-configuration boot `
2. reboot
3. lsmod | grep nvidia

**Expected behavior**
The system boots with nouveau instead of nvidia drivers.

**Additional context**
```
  specialisation.nouveau = { 
    inheritParentConfig = true; 
    configuration = { 
        boot.blacklistedKernelModules = [ 
          # disable nvidia
          "rivafb"
          "nvidiafb"
          "rivatv"
          "nv"
          "nvidia"
          "nvidia-drm"
          "nvidia_drm"
          "nvidia-modeset"
          "nvidia_modeset"
          "nvidia-uvm"
          "nvidia_uvm"
          "i2c_nvidia_gpu"
          "ipmi_msghandler"
          "ipmi_devintf"
        ];
      # non nvidia configuration
      services.xserver.videoDrivers = [ "modeset" "nouveau" ];
      hardware.nvidia = { 
        modesetting = false;
        #nvidiaPersistenced.enable = false;
      };  
    };  
  };  

```

**Notify maintainers**

@grahamc 
@adisbladis

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.18, NixOS, 20.09pre230335.9480bae3370 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.09pre230335.9480bae3370"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: specialisation

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92999
