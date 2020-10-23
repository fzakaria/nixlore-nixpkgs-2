From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libinput module failing to load, wanted `GLIBC_2.32` but have `glibc 2.31`
Date: Fri, 23 Oct 2020 12:11:59 +0000
Message-ID: <101457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101457
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The `libinput` module fails to load when x11 starts meaning I can't use my keyboard or mouse, external or attached to the laptop.

**To Reproduce**
IDK if it's actually reproducable but...
Steps to reproduce the behavior:
1. use my config
2. update unstable channel
3. nixos-rebuild switch & home-manager switch
4. startx
5. stuck

**Expected behavior**
I expect libinput to load and to be able to use my keyboard and mouse

**Logs**
```logs
[   142.274] (II) LoadModule: "libinput"
[   142.276] (II) Loading /nix/store/1kqkizi2rn5fwyvzw5jpl4iim8pdavp9-xf86-input-libinput-0.28.2/lib/xorg/modules/input/libinput_drv.so
[   142.278] (EE) Failed to load /nix/store/1kqkizi2rn5fwyvzw5jpl4iim8pdavp9-xf86-input-libinput-0.28.2/lib/xorg/modules/input/libinput_drv.so: /nix/store/bpgdx6qqqzzi3szb0y3di3j3660f3wkj-glibc-2.31/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/g8qsms0ibvg7cr568jd31ywkgq045vpk-glib-2.64.5/lib/libglib-2.0.so.0)
[   142.278] (EE) Failed to load module "libinput" (loader failed, 0)
[   142.278] (EE) No input driver matching `libinput'
[   142.278] (II) Falling back to input driver `libinput'
[   142.278] (II) LoadModule: "libinput"
[   142.278] (II) Loading /nix/store/1kqkizi2rn5fwyvzw5jpl4iim8pdavp9-xf86-input-libinput-0.28.2/lib/xorg/modules/input/libinput_drv.so
[   142.278] (EE) Failed to load /nix/store/1kqkizi2rn5fwyvzw5jpl4iim8pdavp9-xf86-input-libinput-0.28.2/lib/xorg/modules/input/libinput_drv.so: /nix/store/bpgdx6qqqzzi3szb0y3di3j3660f3wkj-glibc-2.31/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/g8qsms0ibvg7cr568jd31ywkgq045vpk-glib-2.64.5/lib/libglib-2.0.so.0)
[   142.278] (EE) Failed to load module "libinput" (loader failed, 0)
# and on and on and on
```
**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@codyopel

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.14, NixOS, 21.03pre246543.24c9b05ac53 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"home-manager, nixos-21.03pre248170.007126eef72, nixos-hardware"`
 - channels(jk): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

My x11 is managed by home-manager. I'm currently using a rolled nixos generation & home-manager generation so I can post this.

started x11 with startx
Currently working `.xinitrc`, broken generation should be pretty similar
```bash
if [ -z "$HM_XPROFILE_SOURCED" ]; then
  . ~/.xprofile
fi
unset HM_XPROFILE_SOURCED

systemctl --user start hm-graphical-session.target



/nix/store/lhn5xn25myligcgq2l0h8r95v5zsfmv1-i3-gaps-4.18.2/bin/i3

systemctl --user stop graphical-session.target
systemctl --user stop graphical-session-pre.target

# Wait until the units actually stop.
while [ -n "$(systemctl --user --no-legend --state=deactivating list-units)" ]; do
  sleep 0.5
done
```
Stripped down configs:

`/etc/nixos/configuration.nix`
```nix
{ config, pkgs, ... }:

let
  linuxPackages = pkgs.linuxPackages_latest;
  hm = import <home-manager> {};
in {
  imports = [
    ./hardware-configuration.nix
    ./nixos-hardware/lenovo/thinkpad/x1-extreme/gen1
  ];

  boot.tmpOnTmpfs = true;
  # Use the systemd-boot EFI boot loader.
  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
    kernelPackages = linuxPackages;
    kernelModules = [ "kvm-intel" ];
    # extraModulePackages = [ config.boot.kernelPackages.exfat-nofuse ]; exfat should be in kernel >= 5.4
    extraModulePackages = [ linuxPackages.v4l2loopback ];
  };

  system.activationScripts.symlinkBinBash = ''
    ln -sf /run/current-system/sw/bin/bash /bin/bash
  '';

  programs.bash.enableCompletion = true;

  environment.systemPackages = with pkgs; [
    bash-completion
    hm.home-manager
  ];
  # Required for zsh completion
  environment.pathsToLink = [ "/share/zsh" ];

  # Sound
  sound.enable = true;
  hardware.pulseaudio = {
    enable = true;
    # Bluetooth support
    package = pkgs.pulseaudioFull;
    support32Bit = true; # Steam fix
  };
  boot.extraModprobeConfig = ''
    options snd slots=snd-hda-intel
  '';

  nixpkgs.config.allowUnfree = true;

  services = {
    xserver = {
      enable = true;
      layout = "gb";
      libinput.enable = true;
      displayManager.startx.enable = true;
      desktopManager.session = [
        {
          name = "home-manager";
          start = ''
            ${pkgs.runtimeShell} $HOME/.hm-xsession &
            waitPID=$!
          '';
        }
      ];
    };
  };

  # Hardware encoding
  nixpkgs.config.packageOverrides = pkgs: {
    vaapiIntel = pkgs.vaapiIntel.override { enableHybridCodec = true; };
  };

  hardware = {
    bluetooth.enable = true;
    cpu.intel.updateMicrocode = true;
    # bumblebee.enable = true;
    opengl = {
      enable = true;
      driSupport32Bit = true; # steam fix
      extraPackages = with pkgs; [
        vaapiIntel
        vaapiVdpau
        libvdpau-va-gl
        intel-media-driver # only available starting nixos-19.03 or the current nixos-unstable
      ];
    };
  };

  # Optimus
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware = {
    nvidia = {
      modesetting.enable = true;
      prime = {
        sync.enable = true;
        nvidiaBusId = "PCI:1:0:0";
        intelBusId = "PCI:0:2:0";
      };
    };
  };

  # Auto suspend settings
  powerManagement.enable = true;
  services.logind = {
    lidSwitch = "suspend";
    lidSwitchDocked = "ignore";
    lidSwitchExternalPower = "ignore";
  };
  services.tlp.enable = true;

  users = {
    users.jk = {
      isNormalUser = true;
      extraGroups = [ "wheel" "docker" "networkmanager" "video" "audio" ];
    };
  };

  system.stateVersion = "20.09";
}
```
(commit `7accb4efab5c4e1e680f4f632a52cba5243a8cb6`, was working on making a gen1 based off the exisiting gen2)
`/etc/nixos/nixos-hardware/lenovo/thinkpad/x1-extreme`
```nix
{
  imports = [
    ../.
    ../../../common/cpu/intel
    ../../../common/pc/laptop/acpi_call.nix
    ../../../common/pc/laptop/ssd
  ];
}
```
`home.nix`
```nix
{ config, pkgs, lib, ... }:

{
  imports = [ ./i3.nix ];

  xsession.enable = true;
  # installed dconf manually
  # nix-env --query
  # home-manager-path
  # xauth-1.1
  # xinit-1.4.1

  home.username = "jk";
  home.homeDirectory = "/home/jk";
  home.stateVersion = "20.09";
}
```
`i3.nix`
```nix
{ config, lib, pkgs, ... }:
let
  mod = "Mod4";
in
{
  # https://discourse.nixos.org/t/opening-i3-from-home-manager-automatically/4849/8
  # xsession.scriptPath = ".hm-xsession";
  xsession.scriptPath = ".xinitrc";

  home.packages = with pkgs; [
    dconf # Required for 'Activating dconfSettings'
  ];

  xsession.windowManager.i3 = {
    enable = true;
    config = {
      modifier = mod;

      terminal = "alacritty";
      bars = [ ];

      # ...

      keybindings = lib.mkOptionDefault {
        # Focus
        "${mod}+j" = "focus left";
        "${mod}+k" = "focus down";
        "${mod}+l" = "focus up";
        "${mod}+semicolon" = "focus right";
        # ...
      };
    };
  };
}
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101457
