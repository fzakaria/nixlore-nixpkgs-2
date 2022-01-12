From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cinnamon module conflicts with the KDE theme manager
Date: Wed, 12 Jan 2022 21:27:56 +0000
Message-ID: <154808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154808
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If `services.xserver.cinnamon.enable` is set, then https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/cinnamon.nix#L181 sets `qt5.enable`, along with some settings I presume are usable in a Cinnamon configuration. This ends up setting `QT_STYLE_OVERRIDE=adwaita`.

If KDE is also enabled then this overrides only part of the application theme. If the user then also selects a 'dark' style such as adwaita-dark, then the result is light grey text on a light grey background. For foreground windows this renders their text entirely invisible.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable cinnamon & plasma5.
2. Launch plasma5, and select Breeze Dark.
3. Run any of a number of applications, for instance Spectacle.

### Expected behavior
Themes should be consistent, or at least text should be readable. Alternately, there should be an assert to prevent this scenario.

### Screenshots
https://usercontent.irccloud-cdn.com/file/aqvj3AcZ/image.png

### Notify maintainers

@mkg20001

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.11-zen1, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.6.0pre20211217_6e6e998`
 - channels(root): `""`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154808
