From: "LBensman" <LBensman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `config.boot.kernelPackages` seemingly ignores nvidia driver override attempts
Date: Thu, 01 Jul 2021 16:16:09 +0000
Message-ID: <128895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128895
X-GitHub-Login: LBensman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm currently on 18.03 release1 and trying to upgrade NVidia driver from `390` defined in 18.03 to `460` to add support for newer hardware.  The setup is for cooking a firmware image to "flash" onto hardware.

Based on this [Nix Wiki](https://nixos.wiki/wiki/Linux_kernel) and this [forum post](https://discourse.nixos.org/t/linuxpackages-5-10-nvidia-x11-attribute-extend-missing-at-nix-kernel-nix31/11934/3), it seems that config.boot.kernelPackages exists exactly to be able to do that - provide custom kernel / kernel-package set to configure boot of the system.  Perhaps I'm mis-reading the intent of this option, but as far as I can tell, it seems to be the way to do it.

So I'm trying to edit my default.nix in the project and add these definitions for `nvidida_x11` override to pull newer version:
```nix
let

  kernel = pkgs.linuxPackages.kernel;
  nvidia_x11 = (pkgs.lib.makeExtensible (self: with self; {
    callPackage = pkgs.newScope self;

    inherit kernel;
    inherit (kernel) stdenv; # in particular, use the same compiler by default

    nvidiaPackages = callPackage ./nix/nvidia-x11/linux { };
    nvidia_x11 = nvidiaPackages.forward_460;
    # nvidia_x11 = nvidiaPackages.stable;
  })).nvidia_x11;

  kernelPackagesWithCustomNvidia = pkgs.linuxPackages // { inherit nvidia_x11; };

```
and then later in a section defining a function to provide system configuaration I do:
```nix
    configuration = { config, lib, pkgs, ... }: with lib; {
      imports = [
        ./nix/modules/firmwaredefs.nix
      ];

      system.nixos.version = "${someVersion}${someBuild}";
      services.openssh = {
        enable = true;
        permitRootLogin = "yes";
      };
      services.ntp.enable = true;
      programs.vim.defaultEditor = true;
      environment.systemPackages = [
        pkgs.htop pkgs.openssl pkgs.linuxPackages.perf
      ];
      environment.etc.vimrc.text = ''
..... some stuff here
      '';

      environment.loginShellInit = ''
.... bluh
      '';

      networking = {
        firewall.enable = false;
        interfaces = { eno1np0 = { }; };
        localCommands = ''
          export BUSYBOX=${pkgs.busybox}/bin
        '';
      };

      sound.enable = false;
      programs.man.enable = false;
      services.nixosManual.enable = false;
      fonts.fontconfig.enable = false;
      powerManagement.enable = false;
      programs.info.enable = false;
      security.polkit.enable = false;
      security.sudo.enable = false;
      services.udisks2.enable = false;
      i18n.supportedLocales = [ "en_US.UTF-8/UTF-8" ];
      time.timeZone = "America/New_York";
      hardware.opengl.enable = true;
      services.xserver.videoDrivers = [ "nvidia" ];
      boot.kernelPackages = builtins.trace "pkgs.linuxPackages.nvidia_x11 (override): ${kernelPackagesWithCustomNvidia.nvidia_x11}" kernelPackagesWithCustomNvidia;
      # boot.kernelPackages =  kernelPackagesWithCustomNvidia;

```
but it doesn't seem to take the override.  `builtins.trace` here outputs `trace: pkgs.linuxPackages.nvidia_x11 (override): /nix/store/gpr63dwaim8vkl5aapqwzg2rsjzhw4ca-nvidia-x11-460.73.01-4.14.90`, but when system is flashed and boots, nvidia drivers are `390`.

I further made a copy of `modules/hardware/video.nix` and put
```nix
  nvidiaForKernel = kernelPackages:
    if elem "nvidia" drivers then
builtins.trace "nvidia.nix sees ${kernelPackages.nvidia_x11}"
        kernelPackages.nvidia_x11
```
in section where it takes kernelPackages, and here trace gives `trace: nvidia.nix sees /nix/store/0sq59kw5vr84bjm5102xpk8brydpiqkh-nvidia-x11-390.67-4.14.90`.  So it doesn't seen the package override provided via `boot.kernelPacages`.  Either I'm missing something, or it's a bug.

Note that `nvidiaPackages.forward_460` is a custom derivation that I added in copy of `os-specific/linus/nvidia-x11/default.nix` (and adjusted as necessary to get driver working).  I know that version derivation is good because I got it "to take" by copying `nvidia.nix` and changing its code to ignore what's passed into the function, and always return the overriden package.  It works (confirmed with system booting up and code seeing modern cards installed), but that seems like a workaround around this bug, rather than "right way to do".

1 _I know 18.03 is outdated, and 21.05 actually defines the driver I need to use, but unfortunately I attempted upgrade from 18.03 to 19.0x, and it prohibitively increased our build time from 20 minutes to 8+ hours.  I need to come back to that project and reattempt, and even try to go to 20 or 21 release, but "it's complicated." (mostly because 19 completely changed structure and definitions for clang/llvm and static builds, with little cached in Hydra, so we had to change most of our nix definitions to even get it to try to compile, and that process now takes 8+ hours, which we cannot afford (plus IIRC build doesn't quite finish still).  It's been awhile and upgrade is on todo list: so reply to "just upgrade" won't quite cut it here.  This is realy an apparent bug report._

**To Reproduce**
Steps to reproduce the behavior:
1. create expression for system config that uses different nvidia driver version, similar to above code.
2. override the `pkgs.linuxPackages` set to replace `nvidia_x11` with overridden value.
3. try to configure system with that configuration, and notice that drivers don't upgrade.
4. Examine value flowing through nvidia.nix and see that `kernelPackages` doesn't receive value passed to `boot.kernelPackages` config set.

**Expected behavior**
Overridden package is used, allowing override of default driver.

**Notify maintainers**

Sorry, don't see who would be relevant here.

**Metadata**
> Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.25-linuxkit`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixpkgs-18.03.133402.cb0e20d6db9"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
`config.boot.kernelPackages`
# a list of nixos modules affected by the problem
module:
`os-specific/linus/nvidia-x11/default.nix`
also probably config handling module, but not sure which one.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128895
