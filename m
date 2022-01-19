From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mkShell broken when no nixpkgs flake or in NIX_PATH, and system's bash < 4.4
Date: Wed, 19 Jan 2022 19:09:40 +0000
Message-ID: <155706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155706
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On a non-NixOS distrib, when there is no `nixpkgs` in the flake registry or in `$NIX_PATH`, `nix-shell` falls back to the `bash` in the system.

When the bash version is 4 (like on CentOS7), I get the error: `bash: shopt: inherit_errexit: invalid shell option name`
(see reproduction steps for more)

NOTE: I removed `nixpkgs` from the registry to always ensure I use my pinned version, and I have full control on where my packages comes from. No hidden global state!

### Steps To Reproduce
Steps to reproduce the behavior:
1. Write a simple `mkShell` invocation:

   In a file `foo.nix`:
   ```nix
   let
     nixpkgs = builtins.getFlake "pkgs"; # this is the name of my own nixpkgs flake, pinned appropriately
     pkgs = nixpkgs.legacyPackages.x86_64-linux;
   in pkgs.mkShell {
     packages = [
       pkgs.just
     ];
   }
   ```
2. Running `nix-shell foo.nix` I get:
   ```console
   $ nix-shell foo.nix
   error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)
   
          at «string»:1:9:
   
               1| (import <nixpkgs> {}).bashInteractive
                |         ^
   will use bash from your environment
   
   bash: shopt: inherit_errexit: invalid shell option name
   ```
3. => I'm back to my initial shell, It didn't enter the nix-shell.

### Expected behavior
Enter the nix-shell without error!

### Additional context: bash version
```console
$ bash --version   # binary is in /usr/bin/bash
GNU bash, version 4.2.46(2)-release (x86_64-redhat-linux-gnu)
Copyright (C) 2011 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
...
```
### Additional context: PR introducing the failing option

The `inherit_errexit` shell option was added in #139508.

It's set unconditionally:
https://github.com/NixOS/nixpkgs/blob/82500ee3bc3f8c36a7f95bd9b8a076139ab1039d/pkgs/stdenv/generic/setup.sh#L3-L9
And proceeds to check the bash version is >= 4 just after.

My take would be to set this option only for bash version > 4. (or whatever version this was added in)

### Notify maintainers

### Metadata
```console
$ NIX_PATH=nixpkgs=channel:nixos-21.11 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-1160.2.2.el7.x86_64, CentOS Linux, 7 (Core)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20211006_53e4794`
 - channels(cloud-user): `"legacy-nixpkgs-channel-21.05.4116.46251a79f75, nixos-20.09-20.09.1884.80666202999"`
 - nixpkgs: `/nix/store/2wlj55g2gppcgr2mzsvbblsapnsqp8kd-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155706
