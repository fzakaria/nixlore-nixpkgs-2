From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zziplib: convert back to autotools build
Date: Sun, 21 Jun 2020 23:02:43 +0000
Message-ID: <91260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91260
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cmake support in the v0.13.x branch is not very good. It heavily
relies on add_custom_command and is fragile.

The specific problem we ran into is that the install phase would not
create some of the symlinks on darwin. This breaks reverse
dependencies (e.g. texlive).

Fixes: 4f701dd3 ('zziplib: 0.13.69 → 0.13.71')

###### Motivation for this change

zziplib on darwin after #85147 is missing libzzip.dylib, libzzip.la, but provides libzzip-0.13.0.71.dylib:
```
# diff -u <(ls -1 old/lib | sort) <(ls -1 new/lib | sort)
--- /dev/fd/11  2020-06-21 18:33:23.000000000 -0400
+++ /dev/fd/12  2020-06-21 18:33:23.000000000 -0400
@@ -1,13 +1,13 @@
+libzzip-0.13.0.71.dylib
 libzzip-0.13.dylib
-libzzip.dylib
-libzzip.la
+libzzip-0.dylib
+libzzipfseeko-0.13.0.71.dylib
 libzzipfseeko-0.13.dylib
-libzzipfseeko.dylib
-libzzipfseeko.la
+libzzipfseeko-0.dylib
+libzzipmmapped-0.13.0.71.dylib
 libzzipmmapped-0.13.dylib
-libzzipmmapped.dylib
-libzzipmmapped.la
+libzzipmmapped-0.dylib
+libzzipwrap-0.13.0.71.dylib
 libzzipwrap-0.13.dylib
-libzzipwrap.dylib
-libzzipwrap.la
+libzzipwrap-0.dylib
 pkgconfig
```
This PR unbreaks `texlive.bin.core-big` on darwin.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91260
base-commit: 42ab6da6a8ae1318d5e3a5f3a2bc3dcd7196f07c
