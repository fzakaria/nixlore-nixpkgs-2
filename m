From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] patchelf: add patch: false alarm for non overlapping sections
Date: Tue, 08 Dec 2020 09:47:48 +0000
Message-ID: <106340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106340
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Starting with version 0.12, patchelf sometimes returns an error complaining about overlapping sections.  The build of tsm-client reports the following error message

> unsupported overlap of SHT_NOTE and PT_NOTE

see https://github.com/NixOS/nixpkgs/issues/106257

There is a patch available in this patchelf pull request: https://github.com/NixOS/patchelf/pull/230
The pull request at hand adds the patch to the nixpkgs patchelf build recipe.  This fixes the `tsm-client` package, maybe more.


###### Note on local tests

Due to lack of machine power, **I cannot fully test this commit**.  It tries to rebuild stdenv again, and would even try to build the whole world to obtain a NixOS system for testing.
However, I tested the patch by building the attached recipe with current nixos-unstable (`83cbad92d73`) and also with current nixos-20.09 (`3a02dc9edb2`).  This generates a working patchelf alone, then uses a modified autoPatchelfHook to inject the fixed patchelf into the `PATH` of the tsm-client build.  It makes tsm-client build correctly (on unstable and on 20.09).
Note that the attached recipe below can also be used as a workaround to build a working tsm-client.

[tsm-client-fix.nix.txt](https://github.com/NixOS/nixpkgs/files/5658338/tsm-client-fix.nix.txt)

Notifying patchelf maintainer: @edolstra


###### Things done

See the note on local tests above.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS: x86_64
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`: too much
- [x] Tested execution of all binary files (usually in `./result/bin/`): indirectly tested, by building `tsm-client`
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after): 39,441,192 Bytes + 240 Bytes = 39,441,432 Bytes (this is the increase measured with the patchelf build by the attached recipe)
- [x] Ensured that relevant documentation is up to date: *no changes needed*
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/106340
base-commit: f23f63a7b8a648cc6228d2098f7f69fb556c3e7b
