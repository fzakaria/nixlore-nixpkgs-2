From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't get Zink working
Date: Sun, 21 Aug 2022 21:18:42 +0000
Message-ID: <187791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187791
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As seen in #122147 Zink can be built as part of Mesa now. Right now, as far as I can tell, Zink is *not* built by default? If it is, then that's something else to note.

Basically, `zink_dri.so` don't appear in `/run/opengl-driver/lib/dri/`, even when I override mesa IE
`mesa = pkgs.mesa.override { galliumDrivers = [ "zink" "r600" "swrast" "nouveau" "i915" "iris" ]; };` and then install it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Attempt to add Zink to system
2. Nix recognizes the change and rebuilds Mesa from the ground up
3. Zink is not actually enabled.

### Expected behavior
`zink_dri.so` should appear and be usable to the system

### Screenshots

![Screenshot from 2022-08-21 17-15-15](https://user-images.githubusercontent.com/3945538/185811221-0ef33824-75f8-4228-a22a-d1a9e94cb273.png)

![Screenshot from 2022-08-21 17-15-56](https://user-images.githubusercontent.com/3945538/185811227-b200b95c-5a41-4921-aa5f-027143aab700.png)

https://github.com/Krutonium/My_Unified_NixOS_Config/blob/3265f9f736da0f2597e37f12da04ab8285683233/desktops/gnome.nix#L3-L6

### Notify maintainers

@primeos  https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix#L10553
@vcunat https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix#L13669
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/mesa/default.nix#L278

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.14-zen1, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(krutonium): `""`
 - channels(root): `"nixos-21.11.335665.0f316e4d72d, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187791
