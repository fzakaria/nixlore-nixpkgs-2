From: "aycanirican" <aycanirican@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] guid: fix compilation of Setup.hs and disable tests
Date: Sun, 24 May 2020 06:48:01 +0000
Message-ID: <88754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88754
X-GitHub-Login: aycanirican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Motivation for this change

`haskellPackages.guid` doesn't compile due to the error below:
```
% nix-shell -I. -p haskellPackages.guid                              
these derivations will be built:
  /nix/store/7xz2i3rq5ddh0ns9kbv82f3bv78xydfa-guid-0.1.0.drv
building '/nix/store/7xz2i3rq5ddh0ns9kbv82f3bv78xydfa-guid-0.1.0.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/blamkv8vbxc4nyzs61llligwi1bz9v4f-ghc-8.8.3.
unpacking sources
unpacking source archive /nix/store/za6hxapidmb06sv17gkgq3dx6y2nw6gj-guid-0.1.0.tar.gz
source root is guid-0.1.0
setting SOURCE_DATE_EPOCH to timestamp 1460276507 of file guid-0.1.0/guid.cabal
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/private/var/folders/b8/hhb93lms7mb097rx6lq3zq1m0000gn/T/nix-build-guid-0.1.0.drv-0/setup-package.conf.d -j8 -threaded -rtsopts
[1 of 1] Compiling Setup            ( Setup.hs, /private/var/folders/b8/hhb93lms7mb097rx6lq3zq1m0000gn/T/nix-build-guid-0.1.0.drv-0/Setup.o )

<no location info>: error:
    output was redirected with -o, but no output will be generated
because there is no Main module.

builder for '/nix/store/7xz2i3rq5ddh0ns9kbv82f3bv78xydfa-guid-0.1.0.drv' failed with exit code 1
error: build of '/nix/store/7xz2i3rq5ddh0ns9kbv82f3bv78xydfa-guid-0.1.0.drv' failed
```
Removing module declaration in `Setup.hs` fixes the problem. Also tests are failing due to the dependency on hspec-discover, I just disabled them since there actually are no tests.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88754
base-commit: e8070cf31e2d6db9057912f32ad6557e3ed41c77
