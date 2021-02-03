From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/stage1: chroot stage 2 init exists check so symlink resolve
Date: Wed, 03 Feb 2021 20:05:04 +0000
Message-ID: <111802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111802
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This improves the stage 2 init exists test by chrooting to `$targeRoot` before performing it
- intermediate symlinks are now accepted
- broken symlinks are now correctly detected

The reason I put together this patch is for the first of these. I'm direct booting in KVM (i.e., using KVM as my boot loader), which results in me passing in an init path that has symlinks in the middle of it (i.e., `/nix/var/nix/profiles/system/init`). While this used to work under the faulty logic test discussed in #49537, it stopped once the #49537 fix was pulled.

@lheckemann as author of original logic correction fix
@edolstra @abbradar @vcunat as major contributors to stage-1-init.sh

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111802
base-commit: ae4b158b6d20549b348ded89bfd2c4c657089c61
