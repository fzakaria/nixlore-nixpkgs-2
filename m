From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell builds do not always build/source test dependencies
Date: Fri, 20 Nov 2020 03:49:50 +0000
Message-ID: <104349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104349
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The Haskell build framework does not appear to appropriately source Haskell packages in the `nix-shell` environment when `doCheck = false` for the entire Haskell package set _except_ a single packages (in this case, the package being developed.

See [this repository](https://github.com/jkachmar/haskell-nix-repro) for a reproduction; specific areas of interest are as follows:
- [the `mkDerivation` override disabling tests](https://github.com/jkachmar/haskell-nix-repro/blob/trunk/default.nix#L27-L33)
- [the overlay that re-enables tests for the package-under-test](https://github.com/jkachmar/haskell-nix-repro/blob/trunk/default.nix#L45-L47)

**To Reproduce**
Steps to reproduce the behavior:
1. Clone [this repository](https://github.com/jkachmar/haskell-nix-repro)
2. Invoke `nix-shell`
3. Observe the following:
    -  `hspec` is neither built by Nix, nor included in the packages displayed by the `shellHook` call to `ghc-pkg list`
    - calling `cabal test` from within the shell will attempt to download dependencies from Hackage
4. Additionally, one can apply the following patch and observe the following:
    - `hspec` _is_ built by Nix however it is still _not_ displayed by the `shellHook` call to `ghc-pkg list`
    - calling `cabal test` still attempts to download the package from Hackage, even though we observed that it was compiled by Nix

patch
```patch
diff --git a/shell.nix b/shell.nix
index 31d485e..eaf8bf4 100644
--- a/shell.nix
+++ b/shell.nix
@@ -1,11 +1,10 @@
 let
-  inherit (import ./default.nix {}) haskellPkgs;
+  inherit (import ./default.nix {}) haskellPkgs pkgs;
 in
 
-haskellPkgs.shellFor {
-  packages = p: [ p.repro ];
-  nativeBuildInputs = [ haskellPkgs.cabal-install ];
-  shellHook = ''
-    ghc-pkg list
-  '';
+pkgs.mkShell {
+  buildInputs = [
+    (haskellPkgs.ghcWithPackages (p: [p.repro]))
+    pkgs.cabal-install
+  ];
 }
```
**Expected behavior**
Nix's Haskell build framework should support the following behavior:
- disabling all tests in a package set _while also_ selectively enabling tests for a subset of packages as desired
- appropriately sourcing the transitive dependency tree of all enabled components in a Haskell project within the `nix-shell` environment's GHC `pkgdb`

**Notify maintainers**

ping @cdepillabout, as we spoke about this on Slack.

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20201102_550e11f`
 - channels(jkachmar): `"darwin"`
 - channels(root): `"nixpkgs-21.03pre246624.cfed29bfcb2"`
 - nixpkgs: `/nix/store/s18y38xsw017icfnskgasfxy437ms267-13jxji98gdq08mzcxsk9gvm70cd5fkzr-darwin-stable-src`
```
NOTE: My personal Nix configuration is fairly involved; at the time of writing I've tested this with:
- [this nixpkgs-20.09 checkout](https://github.com/jkachmar/dotnix/blob/f289e402b23e4b1b43d681e47bfa5d575b7a6297/nix/sources.json#L2-L13)
- [this nixpkgs-unstable checkout](https://github.com/jkachmar/dotnix/blob/f289e402b23e4b1b43d681e47bfa5d575b7a6297/nix/sources.json#L62-L73)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104349
