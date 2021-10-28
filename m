From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: swaylock isn't added to `/etc/pam.d` by default
Date: Thu, 28 Oct 2021 12:05:32 +0000
Message-ID: <143365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143365
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
swaylock isn't added to `/etc/pam.d` by default, causing the issue described in https://github.com/swaywm/sway/issues/3631, at least when using a window manager different from Sway.

### Steps to reproduce
Use a WM different from sway (such as `river`) and attempt using swaylock.

## Temporary fix
It works as expected on sway because of this line:
https://github.com/NixOS/nixpkgs/blob/2ddc335e6f32b875e14ad9610101325b306a0add/nixos/modules/programs/sway.nix#L135

As such, adding the line above should circumvent the issue.

## Technical details
```sh-session
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.75, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11pre325514.a4bf4434570"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143365
