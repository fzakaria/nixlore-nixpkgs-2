From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: makeWrapper doesn't cross compile
Date: Sun, 08 Aug 2021 10:28:56 +0000
Message-ID: <133113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133113
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
So, I tried to see if I could cross compile a package I made (not yet merged). I found the strange error
```
error: attribute 'runtimeShell' missing

       at /nix/store/2mkfc16s5pw8xbzrgbvnm9643mph50c3-nixos-21.11pre304909.d0044b0e7d5/nixos/pkgs/top-level/all-packages.nix:621:79:

          620|
          621|   makeWrapper = makeSetupHook { deps = [ dieHook ]; substitutions = { shell = targetPackages.runtimeShell; }; }
             |                                                                               ^
          622|                               ../build-support/setup-hooks/make-wrapper.sh;
(use '--show-trace' to show detailed location information)

```
This seems to affect every package that use makeWrapper

### Steps To Reproduce
Steps to reproduce the behavior:
1. run ``nix-build "<nixpkgs>" --arg crossSystem "{ config = \"x86_64-pc-linux-gnu\"; }" -A asciidoctor``
2. an parsing error should happen

### Expected behavior
The build succeed or fail due to a package not being compatible with cross-compilation

### Additional information
It seemed to work in the past : https://github.com/NixOS/nixpkgs/issues/120726

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.17, NixOS, 21.11.20210720.578dd8d (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `"nixos-21.11pre304909.d0044b0e7d5"`
 - channels(marius): `"home-manager, mariusnur, mlpnur, nur, ricenur"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: makeWrapper
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133113
