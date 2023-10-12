From: "e-tho" <e-tho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `qtct` is generally poorly supported by NixOS/HM
Date: Thu, 12 Oct 2023 14:21:30 +0000
Message-ID: <260696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260696
X-GitHub-Login: e-tho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


These issues apply to my Hyprland + greetd environment, I haven't tested outside of it. 
Here's my current configuration:
```
  qt = {
    enable = true;
    platformTheme = "qtct"; # or "qt5ct" if using NixOS module
    style = {
      package = pkgs.colloid-kde;
      name = "kvantum";
    };
  };
```
When using the `qt` NixOS module, applications launched via systemd services aren't themed, but applications launched via Hyprland are.

When using the `qt` HM module, applications launched via Hyprland aren't themed, but applications launched via systemd services are.

There is currently a [bug](https://github.com/NixOS/nixpkgs/issues/239909) preventing qt6ct from accessing the Kvantum style. 

It is currently [impossible](https://discourse.nixos.org/t/gpg-agent-make-pinentry-qt-respect-the-system-theme/25836) for `pinentry-qt` to use the theme correctly.
```
    gnupg = {
      agent = {
        enable = true;
        pinentryFlavor = "qt";
        enableSSHSupport = true;
      };
      dirmngr.enable = true;
    };
  }; 
```
When I overwrite the xdg lxqt portal style with kvantum, the style is correctly applied but the icons are missing.
```
  portal = {
    enable = true;
    lxqt = {
      enable = true;
      styles = [
        pkgs.libsForQt5.qtstyleplugin-kvantum
      ];
    };
```

When using the HM module, forcing variables QT_QPA_PLATFORMTHEME and QT_STYLE_OVERRIDE via `env` in the Hyprland configuration (equivalent to a wrapper script) file fixes the use of the theme for applications launched by it.

It's a shame because setting up Gtk with the HM module is quite a flawless experience, but qt with `qtct` is something else.

@romildo, @rycee, @thiagokokada, @corngood

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260696
