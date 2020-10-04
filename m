From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell package inline-r-0.10.3 fails to build with missing libRblas.dylib
Date: Sun, 04 Oct 2020 15:13:56 +0000
Message-ID: <99569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99569
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
Preprocessing library for inline-r-0.10.3..
running dist/build/Foreign/R_hsc_make failed (exit code -6)
rsp file was: "dist/build/Foreign/hsc2hscall72491-3.rsp"
output file:"dist/build/Foreign/R.hs"
command was: dist/build/Foreign/R_hsc_make  >dist/build/Foreign/R.hs
error: dyld: Library not loaded: libRblas.dylib
  Referenced from: /nix/store/yq3k8r3amdkva5xjjgapl1nn1vdrnqkh-R-4.0.2/lib/R/lib/libR.dylib
  Reason: image not found
```

**To Reproduce**

shell.nix
```
let

nixpkgsRev = "bc260badaebf67442befe20fb443034d3a91f2b3"; # 20.09-beta
nixpkgsSha256 = "1iysc4xyk88ngkfb403xfq5bs3zy29zfs83pn99kchxd45nbpb5q";

nixpkgs = fetchTarball {
  url = "https://github.com/nixos/nixpkgs/archive/${nixpkgsRev}.tar.gz";
  sha256 = nixpkgsSha256;
};

pkgs = import nixpkgs {};
inherit (pkgs) haskellPackages;

haskellDeps = ps: with ps; [
  base
  (pkgs.haskell.lib.dontCheck inline-r)
];

ghc = haskellPackages.ghcWithPackages haskellDeps;

nixPackages = [
  ghc
  pkgs.haskellPackages.cabal-install
  pkgs.R
  pkgs.rPackages.jsonlite
  ];

in

pkgs.mkShell {
  buildInputs = [
    nixPackages
  ];
}
```

**Expected behavior**

It should give me a shell

**Additional context**

I can fix it with https://github.com/idontgetoutmuch/nixpkgs/commit/8fb83ec8bc1ba619b3e86837db9ceb7aac9d79ac which is based off 20.09-beta but I don't seem to be able to use HEAD (it breaks for another reason).

**Notify maintainers**

@peti  @timokau 

**Metadata**
```
bash-3.2$ nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/nixos-20.03.tar.gz -p nix-info --run "nix-info -m"
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I), at (string):1:9
 - system: `0`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(root): `"nixpkgs-20.09pre227522.d4226e3a4b5"`
 - channels(dom): `"nixpkgs-20.09pre227522.d4226e3a4b5"`
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I), at (string):1:1
 - nixpkgs: `0`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99569
