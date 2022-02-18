From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] haskellPackages.hgeometry: patch for GHC 9.0
Date: Fri, 18 Feb 2022 17:25:50 +0000
Message-ID: <160733.patch.ee56ce6e56c4@nixpkgs.nixlore.dev>
In-Reply-To: <160733@nixpkgs.nixlore.dev>
References: <160733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733/commits/ee56ce6e56c4683d153167cd79fe8c1ddb81b6fb
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index af210ad91413..feba961c6b25 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1751,6 +1751,28 @@ self: super: {
   #   https://github.com/noinia/hgeometry/commit/a6abecb1ce4a7fd96b25cc1a5c65cd4257ecde7a#commitcomment-49282301
   hgeometry-combinatorial = dontCheck (doJailbreak super.hgeometry-combinatorial);
 
+  # Apply unreleased upstream patches allowing to build with GHC >= 9.0
+  # https://github.com/noinia/hgeometry/pull/164#issuecomment-1057478339
+  hgeometry = appendPatch [
+    (pkgs.fetchpatch {
+      name = "hgeometry-ghc-9.0.patch";
+      url = "https://github.com/noinia/hgeometry/pull/164.patch";
+      includes = [
+        "**/Data/Geometry/Box/Internal.hs"
+        "**/Data/Geometry/HyperPlane.hs"
+        "**/Data/Geometry/KDTree.hs"
+        "**/Data/Geometry/Point/*"
+        "**/Data/Geometry/PolyLine.hs"
+        "**/Data/Geometry/RangeTree**"
+        "**/Data/Geometry/Transformation/**"
+        "**/Data/Geometry/Vector**"
+        "**/Algorithms/Geometry/WSPD.hs"
+      ];
+      sha256 = "0wmp0lpns17ixlhkslmakrnkvrjkfg6gc120mlr4lbi6lmlgflm4";
+      stripLen = 1;
+    })
+  ] super.hgeometry;
+
   # Too strict version bounds on ansi-terminal
   # https://github.com/kowainik/co-log/pull/218
   co-log = doJailbreak super.co-log;
