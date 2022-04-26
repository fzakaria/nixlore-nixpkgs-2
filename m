From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mate: touchpad not working correctly
Date: Tue, 26 Apr 2022 20:35:10 +0000
Message-ID: <170489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170489
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

the touchpad space is mapped 1:1 to the screen, but the edge is missing, so you can't reach menus

### Steps To Reproduce
Steps to reproduce the behavior:
1. have computer with touchpad
2. install nixos with mate desktop
3. try to use touchpad

### Expected behavior
working touchpad

### Additional context

This is fixed with:

`services.xserver.libinput.enable = true;`

please add it to https://github.com/NixOS/nixpkgs/blob/5db92536331da585eafa2aa55ce232ac900c9e9d/nixos/modules/services/x11/desktop-managers/mate.nix

like the other desktops do

we should also check if it's missing for other desktops too and see if it's needed

### Notify maintainers
@romildo 

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka), 22.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170489
