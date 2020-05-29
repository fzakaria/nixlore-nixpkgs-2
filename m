From: "soareschen" <soareschen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] haskell: Fix with-packages-wrapper MacOS linker hack for GHC 8.8
Date: Fri, 29 May 2020 09:05:54 +0000
Message-ID: <89156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89156
X-GitHub-Login: soareschen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`with-packages-wrapper.nix` has a hack to workaround the linker limit in MacOS Sierra. However that is now broken with GHC 8.8, because of slight change in the format of the package config. In short, the package config produced by GHC 8.8 has a new line between the key and list of values, while earlier versions have them separated by a single space.

For example, in GHC 8.6 the entry is formatted as:
```
dynamic-library-dirs: /nix/store/8s2jg442gk2p2z2mhlrqh163m7ajqq2m-extra-1.6.21/lib/ghc-8.6.5/x86_64-linux-ghc-8.6.5
                      /nix/store/fn92v9h7gxj9w4z0s2qxsjxb4awczl3h-ncurses-6.2/lib
                      /nix/store/1cygbkyil4flvw8q1fpxn6m783xkxbdq-libffi-3.3/lib
                      /nix/store/3hkj53lkmaz332zv7kcap0rlr5g6vich-gmp-6.2.0/lib
```
While in GHC 8.8, the entry is formatted as:
```
dynamic-library-dirs:
    /nix/store/xlvjnm7qkdaib25lxpwdadihjicj72gs-extra-1.6.21/lib/ghc-8.8.3/x86_64-linux-ghc-8.8.3
    /nix/store/fn92v9h7gxj9w4z0s2qxsjxb4awczl3h-ncurses-6.2/lib
    /nix/store/1cygbkyil4flvw8q1fpxn6m783xkxbdq-libffi-3.3/lib
    /nix/store/3hkj53lkmaz332zv7kcap0rlr5g6vich-gmp-6.2.0/lib
```
This PR fixes the linker hack by modifying the `grep` and `sed` commands to pattern match on either space or new line, so that the hack can work on all versions of GHC.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
This change is [https://reviewable.io/review_button.svg](https://reviewable.io/reviews/nixos/nixpkgs/89156)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89156
base-commit: dea69bccc6c12374cbcbbe2b9d5eeda7da6cb101
