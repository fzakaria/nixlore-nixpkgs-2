From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mod,fix: nixpkgs - if pkgs option is defined, pass on its config
Date: Sun, 06 Nov 2022 23:28:01 +0000
Message-ID: <199926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199926
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Motivation (accessors)
```console
hardware/all-firmware.nix:        assertion = !cfg.enableAllFirmware || config.nixpkgs.config.allowUnfree;
virtualisation/virtualbox-host.nix:    warnings = mkIf (config.nixpkgs.config.virtualbox.enableExtensionPack or false)
```

# Still unsolved (setters)
```console
hardware/video/amdgpu-pro.nix:    nixpkgs.config.xorg.abiCompat = "1.20";
misc/locate.nix:    nixpkgs.config = { locate.dbfile = cfg.output; };
programs/browserpass.nix:    nixpkgs.config.firefox.enableBrowserpass = true;
services/x11/display-managers/lightdm-greeters/tiny.nix:    nixpkgs.config.lightdm-tiny-greeter.conf =
services/x11/desktop-managers/plasma5.nix:      nixpkgs.config.firefox.enablePlasmaBrowserIntegration = true;
services/x11/desktop-managers/gnome.nix:      nixpkgs.config.vim.gui = "gtk3";
config/debug-info.nix:            nixpkgs.config.packageOverrides = pkgs: {
services/desktops/gnome/gnome-browser-connector.nix:    nixpkgs.config.firefox.enableGnomeExtensions = true;
```

But now, at least the option description is a little more accurate (less surprising if you're in such a situation).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/199926
base-commit: 0b0a8153eb0a88353dbf5aa3ee97bc2e2d46dfde
