From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flatpak can't access system fonts and icons
Date: Wed, 14 Apr 2021 16:08:07 +0000
Message-ID: <119433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119433
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Flatpak mounts /usr/share/icons and /usr/share/fonts to /run/host/share/icons and /run/host/fonts respectively. However, this doesn't work on NixOS since all fonts/icons are in their own directories in /nix/store. While the lack of icon theme in flatpak apps is not so a big problem, the lack of system fonts leads to inability to read text written in some languages. The font for Latin characters is Deja Vu is that case that is too bold and has bad readability (at least for me). I'm suffering from this issue for a long time and thought that at some point someone raise this or this will be fixed at some time by someone, but I can't take it anymore :(

**To Reproduce**
Steps to reproduce the behavior:
1. Install any app from flatpak
2. Realize that it uses Deja Vu font and can't display various language families (e.g. CJK), can't display graphical symbols, etc.
3. Realize that it can't use system icons even if it tries

**Expected behavior**
Flatpak is patched so that it can read fonts and icons. Or some option that enables centralized storage of fonts/icons and Flatpak uses it.

**Screenshots**
![изображение](https://user-images.githubusercontent.com/17829319/114741851-b5482400-9d3a-11eb-9e86-65562ed1a439.png)
![изображение](https://user-images.githubusercontent.com/17829319/114742546-62bb3780-9d3b-11eb-8039-0be892a786c5.png)

How it looks like outside of flatpak:
![изображение](https://user-images.githubusercontent.com/17829319/114742714-867e7d80-9d3b-11eb-91bc-363da68dc65c.png)


**Notify maintainers**
@jtojnar

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.11-zen1, NixOS, 21.05pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - nixpkgs: `/run/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: flatpak
# a list of nixos modules affected by the problem
module: services.flatpak
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119433
