From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [aarch64]: haskellPackages.shellFor local hoogle index fails
Date: Sat, 22 Aug 2020 16:39:54 +0000
Message-ID: <96004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96004
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When building a haskell nix-shell environment with a local hoogle index enabled, the hoogle index building fails on aarch64 systems with `haddock: internal error: --read-interface=HUnit,HUnit/HUnit.haddock: openFile: does not exist (No such file or directory)`. On amd64 systems it succeeds.

**To Reproduce**

I discovered the issue in my [project development shell file](https://git.orlives.de/schmittlauch/Hash2Pub/src/commit/c3b1aad1c76f54ef471d5edfed57abb2f6e8fd2b/shell-minimal.nix).
But I hope I managed to create a simpler example expression to reproduce this:

Steps to reproduce the behavior:
1. create the following `bugRepro.nix` file:
```nix
let
  pkgs = import (
    builtins.fetchGit {
      name = "nixpkgs-pinned";
      url = https://github.com/NixOS/nixpkgs/;
      ref = "refs/heads/release-20.03";
      rev = "de3780b937d2984f9b5e20d191f23be4f857b3aa";
    }) {
      # Pass no config for purity
          config = {};
    };
  hp = pkgs.haskell.packages.ghc865;
in
  hp.shellFor {
    withHoogle = true;
    packages = p: [ p.HUnit ];
    buildInputs = with hp;
      [
        cabal-install
      ];
  }
```
2. on an aarch64 system: `nix-shell bug-repro.nix`
3. see the following error message: `haddock: internal error: --read-interface=call-stack,call-stack/call-stack.haddock: openFile: does not exist (No such file or directory)`
4. When building the shell environment on an x86/amd64 system, it succeeds.

build log:

for the minimal example:
```
these derivations will be built:
  /nix/store/cbmbhn1vv9cyr8z6j3kbgk4zzv6rvzqw-hoogle-local-0.1.drv
  /nix/store/v163k3309jv1k2rjjgh389pm19ghfyc2-ghc-8.6.5-with-packages.drv
building '/nix/store/cbmbhn1vv9cyr8z6j3kbgk4zzv6rvzqw-hoogle-local-0.1.drv'...
importing builtin packages
importing other packages
building hoogle database
Starting generate
[1/1] call-stack... 0.01s
Found 1 warnings when processing items

Reordering items... 0.00s
Writing tags... 0.00s
Writing names... 0.00s
Writing types... 0.00s
Took 0.02s
building haddock index
haddock: internal error: --read-interface=call-stack,call-stack/call-stack.haddock: openFile: does not exist (No such file or directory)
builder for '/nix/store/cbmbhn1vv9cyr8z6j3kbgk4zzv6rvzqw-hoogle-local-0.1.drv' failed with exit code 1
cannot build derivation '/nix/store/v163k3309jv1k2rjjgh389pm19ghfyc2-ghc-8.6.5-with-packages.drv': 1 dependencies couldn't be built
error: build of '/nix/store/v163k3309jv1k2rjjgh389pm19ghfyc2-ghc-8.6.5-with-packages.drv' failed
```
for the linked [full project environment](https://git.orlives.de/schmittlauch/Hash2Pub/src/commit/c3b1aad1c76f54ef471d5edfed57abb2f6e8fd2b/shell-minimal.nix):
```
building '/nix/store/jlf6jpk90iidz8ykyd3rdl577b3l220x-cabal2nix-Hash2Pub.drv'...
installing
these derivations will be built:
  /nix/store/vzizg853yn4dd79xgaa9v0qc4y2xzqv2-hoogle-local-0.1.drv
  /nix/store/kiyxqz0sf0yanh92jz2ihmhnnx5gpp4r-ghc-8.6.5-with-packages.drv
building '/nix/store/vzizg853yn4dd79xgaa9v0qc4y2xzqv2-hoogle-local-0.1.drv'...
importing builtin packages
importing other packages
building hoogle database
Starting generate
[2/116] QuickCheck... 1.27s
[5/116] aeson... 1.16s      
[9/116] asn1-encoding... 0.16s 
[13/116] attoparsec... 0.84s
[19/116] basement... 2.79s          
[23/116] blaze-html... 2.87s   
[32/116] colour... 0.50s          
[36/116] cryptonite... 1.55s   
[45/116] free... 1.14s              
[49/116] hspec-core... 0.31s
[53/116] http-client... 0.89s       
[57/116] http2... 0.51s     
[62/116] memory... 0.43s            
[68/116] network-uri... 0.14s       
[71/116] optparse-applicative... 1.10s
[73/116] profunctors... 0.84s
[81/116] scientific... 0.12s   
[84/116] servant... 0.99s      
[87/116] servant-server... 0.58s     
[96/116] th-abstraction... 0.14s    
[104/116] unliftio-core... 0.03s      
[109/116] vector... 4.03s              
[115/116] warp... 0.33s          
[117/116] zlib... 0.49s 
Found 314 warnings when processing items

Reordering items... 0.06s
Writing tags... 0.13s
Writing names... 0.10s
Writing types... 0.73s
Took 42.22s
building haddock index
haddock: internal error: --read-interface=HUnit,HUnit/HUnit.haddock: openFile: does not exist (No such file or directory)
builder for '/nix/store/vzizg853yn4dd79xgaa9v0qc4y2xzqv2-hoogle-local-0.1.drv' failed with exit code 1
cannot build derivation '/nix/store/kiyxqz0sf0yanh92jz2ihmhnnx5gpp4r-ghc-8.6.5-with-packages.drv': 1 dependencies couldn't be built
error: build of '/nix/store/kiyxqz0sf0yanh92jz2ihmhnnx5gpp4r-ghc-8.6.5-with-packages.drv' failed
```
**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"aarch64-linux"`
 - host os: `Linux 4.4.153-perf, Sailfish OS, 3.3.0.16 (Rokua)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(nemo): `"home-manager, nixpkgs-20.09pre239053.1e3f09feaa5"`
 - nixpkgs: `/home/nemo/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [haskellPackages.shellFor, haskellPackages.hoogleLocal]
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96004
