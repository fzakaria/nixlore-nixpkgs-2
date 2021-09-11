From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make NetworkManager plugins optional
Date: Sat, 11 Sep 2021 01:52:27 +0000
Message-ID: <137338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137338
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

At the moment, the NixOS NetworkManager module includes all plugins that are packaged for NixOS. This is problematic on headless systems, because these modules pull in a ton of `gnome` dependencies (including `gtk`), which is not acceptable for a small headless device. I tried overriding those packages with `withGnome = false`, but they pull in too many graphical dependencies nevertheless.

An option to turn these off (in whatever way) would be appreciated.

### Steps to reproduce

1. `networkmanager.enable = true;`
2. `nix-tree path-to-derivation`
3. `/` (search) `gtk`
4. `w` (why-depends)

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

## Ping maintainers

@NixOS/freedesktop

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137338
