From: "3nprob" <3nprob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdm: display fixed at 1024x768 on wayland
Date: Tue, 12 Jul 2022 05:42:55 +0000
Message-ID: <181186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181186
X-GitHub-Login: 3nprob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running qtile via wayland-enabled gdm, the output is only utilizing the top right left 1024x768 corner of the display.

Intel i915 laptop with built-in display.

### Steps To Reproduce
```
services.xserver = {
      enable = true;
      screenSection = ''
        Option "DPI" "192 x 192"
      '';
      serverFlagsSection = ''
        Option "DontZap" "true"
      '';
      dpi = 120;
      windowManager.qtile = {
          enable = true;
          extraOptions = "-b wayland";
      };
      desktopManager.gnome.enable = true;
      displayManager = {
        gdm = {
          enable = true;
          wayland = true;
        };
        defaultSession = "none+qtile";
      };

      libinput.enable = true;
};
xdg.portal = {
      enable = true;
      extraPortals = with pkgs; [
        xdg-desktop-portal-wlr
        # xdg-desktop-portal-gtk # conflicts
      ];
      gtkUsePortal = true;
};
programs.xwayland.enable = true; # or false; same behavior
hardware = {
    cpu.intel = {
      updateMicrocode = true;
    };
    opengl = {
      enable = true;
      driSupport32Bit = true;
      extraPackages = with pkgs; [
        vaapiIntel
        vaapiVdpau
        libvdpau-va-gl
      ];
    };
};
```
### Expected behavior
The native resolution is available.

### Additional context
```
$ xrandr
Screen 0: minimum 16 x 16, current 1024 x 768, maximum 32767 x 32767
XWAYLAND0 connected 1024x768+0+0 (normal left inverted right x axis y axis) 0mm x 0mm
   1024x768      59.92*+
```
`qtile.extraOptions` comes from https://github.com/3nprob/nixpkgs/commit/deb5fb2a8cce56c986e1aff23340cdeedde2a675

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.50, NixOS, 22.05 (Quokka), 22.05.git.b64476b70cddM`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(legogris): `"nixos-unstable-small, nixpkgs, unstable"`
 - channels(root): `"nixos-22.05, nixpkgs"`
 - nixpkgs: `/home/user/nix-defexpr/channels/nixpkgs`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181186
