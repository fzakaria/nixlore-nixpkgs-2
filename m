From: "anka-213" <anka-213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wordnet: Fix darwin build
Date: Mon, 21 Sep 2020 18:08:45 +0000
Message-ID: <98415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98415
X-GitHub-Login: anka-213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Building on darwin was failing with error:
```
14 warnings generated.
clang  -g -O2   -o wishwn  wishwn-tkAppInit.o wishwn-stubs.o -L../lib -lWN -L/nix/store/vmpwxmns16dhv0d1nhyaxjxwjwzazp52-tk-8.6.9/lib -ltk
ld: framework not found Cocoa
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
```
This patch adds the missing dependency on darwin.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98415
base-commit: 4eb55225a17b2b3cccc0f5c4a4adf7e83500f444
