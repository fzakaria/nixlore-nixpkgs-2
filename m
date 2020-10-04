From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Fix closure size
Date: Sun, 04 Oct 2020 00:27:08 +0000
Message-ID: <99519.patch.9ec982535ebb@nixpkgs.nixlore.dev>
In-Reply-To: <99519@nixpkgs.nixlore.dev>
References: <99519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99519/commits/9ec982535ebbf8bad84e4771651768baa696dc08
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-language-server/withWrapper.nix     | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix b/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
index c6fb57639e87..d7c0c74ea682 100644
--- a/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
+++ b/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
@@ -5,6 +5,17 @@ let
   getPackages = version: haskell.packages."ghc${version}";
   getMajorVersion = packages:
     concatStringsSep "." (take 2 (splitString "." packages.ghc.version));
+  tunedHls = hsPkgs:
+    haskell.lib.justStaticExecutables
+    (haskell.lib.overrideCabal hsPkgs.haskell-language-server (old: {
+      postInstall = ''
+        remove-references-to -t ${hsPkgs.ghc} $out/bin/haskell-language-server
+        remove-references-to -t ${hsPkgs.shake.data} $out/bin/haskell-language-server
+        remove-references-to -t ${hsPkgs.js-jquery.data} $out/bin/haskell-language-server
+        remove-references-to -t ${hsPkgs.js-dgtable.data} $out/bin/haskell-language-server
+        remove-references-to -t ${hsPkgs.js-flot.data} $out/bin/haskell-language-server
+      '';
+    }));
   targets = version:
     let packages = getPackages version;
     in [
@@ -14,11 +25,9 @@ let
   makeSymlinks = version:
     concatMapStringsSep "\n" (x:
       "ln -s ${
-        haskell.lib.justStaticExecutables
-        (getPackages version).haskell-language-server
+        tunedHls (getPackages version)
       }/bin/haskell-language-server $out/bin/${x}") (targets version);
-  pkg =
-    haskell.lib.justStaticExecutables haskellPackages.haskell-language-server;
+  pkg = tunedHls haskellPackages;
 in stdenv.mkDerivation {
   pname = "haskell-language-server";
   version = haskellPackages.haskell-language-server.version;
