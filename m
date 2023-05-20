From: "ruby0b" <106119328+ruby0b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.glualint: init at 1.24.3
Date: Sat, 20 May 2023 23:36:14 +0000
Message-ID: <233112.patch.40d608b3eb12@nixpkgs.nixlore.dev>
In-Reply-To: <233112@nixpkgs.nixlore.dev>
References: <233112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233112/commits/40d608b3eb127dc31cd4717bba0d899c4c32ed7f
X-GitHub-Login: ruby0b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-ghc-9.0.x.nix               |  3 +
 .../haskell-modules/non-hackage-packages.nix  |  2 +
 pkgs/development/tools/glualint/default.nix   | 75 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 82 insertions(+)
 create mode 100644 pkgs/development/tools/glualint/default.nix

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
index 3c59f6b80d66..e6c2acb736e3 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
@@ -181,4 +181,7 @@ self: super: {
 
   # Needs OneTuple for ghc < 9.2
   binary-orphans = addBuildDepends [ self.OneTuple ] super.binary-orphans;
+
+  # 2023-05-212: doesn't support Cabal >= 3.8 but GHC 9 works since it ships cabal 3.6
+  uuagc-cabal = doDistribute (unmarkBroken super.uuagc-cabal);
 }
diff --git a/pkgs/development/haskell-modules/non-hackage-packages.nix b/pkgs/development/haskell-modules/non-hackage-packages.nix
index beb81a58d863..803b5c5dfb8e 100644
--- a/pkgs/development/haskell-modules/non-hackage-packages.nix
+++ b/pkgs/development/haskell-modules/non-hackage-packages.nix
@@ -38,4 +38,6 @@ self: super: {
   # Unofficial fork until PRs are merged https://github.com/pcapriotti/optparse-applicative/pulls/roberth
   # cabal2nix --maintainer roberth https://github.com/hercules-ci/optparse-applicative.git > pkgs/development/misc/haskell/hercules-ci-optparse-applicative.nix
   hercules-ci-optparse-applicative = self.callPackage ../misc/haskell/hercules-ci-optparse-applicative.nix {};
+
+  glualint = self.callPackage ../tools/glualint {};
 }
diff --git a/pkgs/development/tools/glualint/default.nix b/pkgs/development/tools/glualint/default.nix
new file mode 100644
index 000000000000..de773f3005ea
--- /dev/null
+++ b/pkgs/development/tools/glualint/default.nix
@@ -0,0 +1,75 @@
+{ mkDerivation
+, aeson
+, base
+, bytestring
+, containers
+, deepseq
+, directory
+, effectful
+, fetchFromGitHub
+, filemanip
+, filepath
+, lib
+, MissingH
+, optparse-applicative
+, parsec
+, pretty
+, signal
+, uu-parsinglib
+, uuagc
+, uuagc-cabal
+}:
+mkDerivation rec {
+  pname = "glualint";
+  version = "1.24.3";
+
+  src = fetchFromGitHub {
+    owner = "FPtje";
+    repo = "GLuaFixer";
+    rev = version;
+    hash = "sha256-FmgQYONm1UciYa4Grmn+y1uVh9RSL90hO2rWusya0C0=";
+  };
+
+  isLibrary = true;
+  isExecutable = true;
+  libraryToolDepends = [ uuagc uuagc-cabal ];
+  libraryHaskellDepends = [
+    aeson
+    base
+    bytestring
+    containers
+    MissingH
+    parsec
+    pretty
+    uu-parsinglib
+    uuagc
+    uuagc-cabal
+  ];
+  executableHaskellDepends = [
+    aeson
+    base
+    bytestring
+    containers
+    deepseq
+    directory
+    effectful
+    filemanip
+    filepath
+    optparse-applicative
+    signal
+  ];
+
+  preBuild = ''
+    echo "Generating attribute grammar haskell files"
+    uuagc --haskellsyntax --data src/GLua/AG/AST.ag
+    uuagc --haskellsyntax --data --strictdata src/GLua/AG/Token.ag
+    uuagc --catas --haskellsyntax --semfuns --wrappers --signatures src/GLua/AG/PrettyPrint.ag
+    uuagc --catas --haskellsyntax --semfuns --wrappers --signatures --optimize src/GLuaFixer/AG/LexLint.ag
+    uuagc --catas --haskellsyntax --semfuns --wrappers --signatures --optimize src/GLuaFixer/AG/ASTLint.ag
+  '';
+
+  homepage = "https://github.com/FPtje/GLuaFixer";
+  description = "Linter for Garry's mod Lua";
+  license = lib.licenses.lgpl21;
+  maintainers = with lib.maintainers; [ ruby0b ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c6ad14c09721..7f49da83400c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18391,6 +18391,8 @@ with pkgs;
 
   global = callPackage ../development/tools/misc/global { };
 
+  glualint = haskell.lib.compose.justStaticExecutables haskell.packages.ghc90.glualint;
+
   gnatcoll-db2ada = callPackage ../development/libraries/ada/gnatcoll/db.nix {
     component = "gnatcoll_db2ada";
   };
