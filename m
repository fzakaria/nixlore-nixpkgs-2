From: "yaitskov" <yaitskov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build conferer from github
Date: Mon, 15 Mar 2021 18:42:09 +0000
Message-ID: <116456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116456
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
conferer library is buildable from hackage, but I cannot build it from github. Some macro feature in hpack file is not working.
Related ticket in[ conferer tracker](https://github.com/ludat/conferer/issues/62).

**To Reproduce**

1. fetch conferer repo. my head was c6c2fd282f2c39e8a65895e5ecf72fdb1ca59754
2. write default.nix:
```
{ nixpkgs ? import <nixpkgs> {} }:
with nixpkgs;

let
  myhaskellPackages = haskell.packages.ghc8104.extend (self: super: {
    conferer = self.callCabal2nix "conferer" ../../haskell/conferer/conferer/packages/conferer {};
  });

  drv = myhaskellPackages.callCabal2nix "hello" ./. {};

  hsTools = with myhaskellPackages; [
    cabal-install hpack hlint 
  ];

  dev = drv.env.overrideAttrs(attr: {
    buildInputs = attr.buildInputs ++ hsTools;
  });

in
  if pkgs.lib.inNixShell then dev else drv
```
3. enter `nix-shell --pure`

**Expected behavior**

nix shell launches successfully.

**Screenshots**

Failed log
```
nix-shell --pure --show-trace
building '/nix/store/qayrqm0646p7nhkcfq7wqkxqkc09p136-cabal2nix-conferer.drv'...
installing
*** found package.yaml. Using hpack...
*** hpack error: "/nix/store/l83j6n6qrw4qpf00yp7dyi4x4p5npyyx-source/package.yaml: Yaml file not found: /nix/utils/package.common.yaml". Exiting.
builder for '/nix/store/qayrqm0646p7nhkcfq7wqkxqkc09p136-cabal2nix-conferer.drv' failed with exit code 1
error: while evaluating the attribute 'NIX_GHC' of the derivation 'ghc-shell-for-hello-0.0.0' at /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/pkgs/development/haskell-modules/generic-builder.nix:615:16:
while evaluating 'ghcWithPackages' at /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:269:23, called from /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/pkgs/development/haskell-modules/generic-builder.nix:608:18:
while evaluating 'withPackages' at /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:120:18, called from /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:269:35:
while evaluating 'callPackageWith' at /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/lib/customisation.nix:117:35, called from /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:120:28:
while evaluating 'makeOverridable' at /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/lib/customisation.nix:67:24, called from /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/lib/customisation.nix:121:8:
while evaluating anonymous function at /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/pkgs/development/haskell-modules/with-packages-wrapper.nix:1:1, called from /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/lib/customisation.nix:69:16:
while evaluating 'closePropagation' at /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/lib/deprecated.nix:160:22, called from /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/pkgs/development/haskell-modules/with-packages-wrapper.nix:45:57:
while evaluating 'uniqList' at /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/lib/deprecated.nix:91:14, called from /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/lib/deprecated.nix:160:29:
while evaluating 'go' at /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/lib/deprecated.nix:92:18, called from /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/lib/deprecated.nix:98:8:
while evaluating 'innerClosePropagation' at /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/lib/deprecated.nix:143:32, called from /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/lib/deprecated.nix:160:52:
while evaluating 'innerClosePropagation' at /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/lib/deprecated.nix:143:32, called from /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/lib/deprecated.nix:149:18:
while evaluating 'callCabal2nix' at /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:220:32, called from /home/dan/demo/nix/hpack-gitarchive/default.nix:6:16:
while evaluating 'callCabal2nixWithOptions' at /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:205:66, called from /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:220:38:
while evaluating 'overrideCabal' at /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/pkgs/development/haskell-modules/lib.nix:37:24, called from /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:216:10:
while evaluating 'callPackageKeepDeriver' at /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:161:33, called from /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:216:25:
while evaluating 'overrideCabal' at /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/pkgs/development/haskell-modules/lib.nix:37:24, called from /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:162:5:
while evaluating 'callPackage' at /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:118:22, called from /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:162:20:
while evaluating 'callPackageWithScope' at /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:78:37, called from /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:118:28:
while evaluating 'makeOverridable' at /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/lib/customisation.nix:67:24, called from /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:101:8:
while evaluating 'drvScope' at /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:91:18, called from /nix/store/30gc80nay98vdvw2c1mpnfp0sfna6sxc-nixpkgs-21.05pre273332.5df05c902cd/nixpkgs/lib/customisation.nix:69:16:
build of '/nix/store/qayrqm0646p7nhkcfq7wqkxqkc09p136-cabal2nix-conferer.drv' failed
```
**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
```
 nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/mhrp1dn6gfifi69jjiy1csscmd58rikm-nix-info
copying path '/nix/store/mhrp1dn6gfifi69jjiy1csscmd58rikm-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.13, Debian GNU/Linux, 10 (buster)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(dan): `"personal, nixpkgs-21.05pre273332.5df05c902cd"`
 - nixpkgs: `/home/dan/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
I suspect the line causes problems:
```
 _common/lib: !include ../../utils/package.common.yaml
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116456
