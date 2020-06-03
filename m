From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] firefox: updates
Date: Wed, 03 Jun 2020 19:51:47 +0000
Message-ID: <89438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89438
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Upstream release day was yesterday.

NSS 3.52.1 instead of 3.53, because it fails to compile with:
```
In file included from blapi.h:11,
                 from loader.h:11,
                 from loader.c:8:
blapit.h:11:10: fatal error: seccomon.h: No such file or directory
   11 | #include "seccomon.h"
      |          ^~~~~~~~~~~~
compilation terminated.
make[2]: *** [../../coreconf/rules.mk:292: Linux5.4_x86_64_gcc_glibc_PTH_64_OPT.OBJ/loader.o] Error 1
make[2]: Leaving directory '/build/nss-3.53/nss/lib/freebl'
make[1]: *** [../coreconf/rules.mk:44: freebl] Error 2
make[1]: Leaving directory '/build/nss-3.53/nss/lib'
make: *** [coreconf/rules.mk:44: lib] Error 2
```
cc @andir

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89438
base-commit: e1b93806ba17694f8891577b98e09eab92cd026d
