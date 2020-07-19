From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pango-view don't work
Date: Sun, 19 Jul 2020 22:31:17 +0000
Message-ID: <93491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93491
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I want to preview a font (https://github.com/NixOS/nixpkgs/issues/93108). pango-view fails to do that.



**To Reproduce**

pango-view works with different backends. all don't work

```
nix-env -iA nixos.fira-code
nix run nixpkgs.pango

pango-view --backend=cairo ~/.nix-profile/share/fonts/truetype/FiraCode-Bold.ttf

pango-view --backend=xft ~/.nix-profile/share/fonts/truetype/FiraCode-Bold.ttf

$ pango-view --backend=ft2 ~/.nix-profile/share/fonts/truetype/FiraCode-Bold.ttf
pango-view: When running ImageMagick 'display' command: Failed to execute child process “display” (No such file or directory)

$ pango-view --backend=x ~/.nix-profile/share/fonts/truetype/FiraCode-Bold.ttf
pango-view: Available --backend options are: cairo/xft/ft2
```

so https://linux.die.net/man/1/pango-view is wrong :|

with cairo and xft, a tiny window opens with white background. that can even be exported
![Screenshot from 2020-07-20 00-23-16](https://user-images.githubusercontent.com/91113/87886658-3cbc6d00-ca1f-11ea-8f6e-7deba389b542.png)

`pango-view --no-display --output=foo.png --backend=cairo ~/.nix-profile/share/fonts/truetype/FiraCode-Bold.ttf`

**Expected behavior**
get font preview

**Additional context**
I use the Pantheon desktop. Any reason why that could lead to this problem? @worldofpeace elementary OS even use pango and cairo themselves https://elementary.io/open-source

**Notify maintainers**
cc pango maintainer @7c6f434c

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.8, NixOS, 20.03.2611.bb8f0cc2279 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"home-manager-20.03, nixos-20.03.2611.bb8f0cc2279, nixos-hardware, nixos-unstable-20.09pre234242.c71518e75bf"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pango
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93491
