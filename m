From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] haskellPackages.hadolint: fix build by disabling static linking
Date: Tue, 16 Feb 2021 09:51:18 +0000
Message-ID: <113287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113287
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Right now `hadolint` build fails with linker errors:
```
hadolint> Linking dist/build/hadolint/hadolint ...
hadolint> /nix/store/rqfgki7ck1bxqhk3hd7wziqhahjadfbj-binutils-2.35.1/bin/ld.gold: error: cannot find -lpthread
hadolint> /nix/store/rqfgki7ck1bxqhk3hd7wziqhahjadfbj-binutils-2.35.1/bin/ld.gold: error: cannot find -lc
hadolint> /nix/store/rqfgki7ck1bxqhk3hd7wziqhahjadfbj-binutils-2.35.1/bin/ld.gold: error: cannot find -lpthread
hadolint> /nix/store/rqfgki7ck1bxqhk3hd7wziqhahjadfbj-binutils-2.35.1/bin/ld.gold: error: cannot find -lrt
hadolint> /nix/store/rqfgki7ck1bxqhk3hd7wziqhahjadfbj-binutils-2.35.1/bin/ld.gold: error: cannot find -lutil
hadolint> /nix/store/rqfgki7ck1bxqhk3hd7wziqhahjadfbj-binutils-2.35.1/bin/ld.gold: error: cannot find -ldl
hadolint> /nix/store/rqfgki7ck1bxqhk3hd7wziqhahjadfbj-binutils-2.35.1/bin/ld.gold: error: cannot find -lpthread
hadolint> /nix/store/rqfgki7ck1bxqhk3hd7wziqhahjadfbj-binutils-2.35.1/bin/ld.gold: error: cannot find -lgmp
hadolint> /nix/store/rqfgki7ck1bxqhk3hd7wziqhahjadfbj-binutils-2.35.1/bin/ld.gold: error: cannot find -lc
hadolint> /nix/store/rqfgki7ck1bxqhk3hd7wziqhahjadfbj-binutils-2.35.1/bin/ld.gold: error: cannot find -lm
hadolint> /nix/store/rqfgki7ck1bxqhk3hd7wziqhahjadfbj-binutils-2.35.1/bin/ld.gold: error: cannot find -lm
hadolint> /nix/store/rqfgki7ck1bxqhk3hd7wziqhahjadfbj-binutils-2.35.1/bin/ld.gold: error: cannot find -lrt
hadolint> /nix/store/rqfgki7ck1bxqhk3hd7wziqhahjadfbj-binutils-2.35.1/bin/ld.gold: error: cannot find -ldl
hadolint> /nix/store/rqfgki7ck1bxqhk3hd7wziqhahjadfbj-binutils-2.35.1/bin/ld.gold: error: cannot find -lffi
hadolint> /nix/store/rqfgki7ck1bxqhk3hd7wziqhahjadfbj-binutils-2.35.1/bin/ld.gold: error: cannot find -lpthread
hadolint> /nix/store/rdgyrdsijyjsc91gxjgg91ngiybl9a77-cryptonite-0.27/lib/ghc-8.10.4/x86_64-linux-ghc-8.10.4/cryptonite-0.27-A4EwJA9VB9sFur3TMsQfrm/libHScryptonite-0.27-A4EwJA9VB9sFur3TMsQfrm.a(Hash.o)(.text..Ls3jos_info+0x9a): error: undefined reference to 'memcpy'
hadolint> /nix/store/rdgyrdsijyjsc91gxjgg91ngiybl9a77-cryptonite-0.27/lib/ghc-8.10.4/x86_64-linux-ghc-8.10.4/cryptonite-0.27-A4EwJA9VB9sFur3TMsQfrm/libHScryptonite-0.27-A4EwJA9VB9sFur3TMsQfrm.a(Types.o):function cryptonitezm0zi27zmA4EwJA9VB9sFur3TMsQfrm_CryptoziHashziTypes_zdfByteArrayAccessDigest1_info: error: undefined reference to 'memcpy'
… and so on …
```
This is because the `static` flag was enabled by default for 1.22.1:

  https://github.com/hadolint/hadolint/commit/e1305042c62d52c2af4d77cdce5d62f6a0a3ce7b#diff-e0ee4e21f8811c1171864cc68ea4005347b1b0ca70626026f251bf4111c2aa6e

We need to disable it in nixpkgs.

Previous chapters in this story:
 - #69311
 - #86161

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113287
base-commit: 6077b3540ebc63760ac417482b6366ce0348b5c4
