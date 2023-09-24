From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 7kaa: 2.15.5 -> 2.15.6
Date: Sun, 24 Sep 2023 06:56:22 +0000
Message-ID: <257034.patch.4dd9f88b86ea@nixpkgs.nixlore.dev>
In-Reply-To: <257034@nixpkgs.nixlore.dev>
References: <257034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257034/commits/4dd9f88b86eaffd8cf6ea1ca79a976a917649728
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/7kaa/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/games/7kaa/default.nix b/pkgs/games/7kaa/default.nix
index f9cd1a457b19..972e959c1ec3 100644
--- a/pkgs/games/7kaa/default.nix
+++ b/pkgs/games/7kaa/default.nix
@@ -16,8 +16,7 @@
 }:
 
 let
-  pname = "7kaa";
-  version = "2.15.5";
+  version = "2.15.6";
 
   musicVersion = lib.versions.majorMinor version;
   music = stdenv.mkDerivation {
@@ -37,14 +36,15 @@ let
     meta.license = lib.licenses.unfree;
   };
 in
-gccStdenv.mkDerivation rec {
-  inherit pname version;
+gccStdenv.mkDerivation (finalAttrs: {
+  pname = "7kaa";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "the3dfxdude";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-Z6TsR6L6vwpzoKTj6xJ6HKy4DxcUBWmYBFi/a9pQBD8=";
+    repo = "7kaa";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-kkM+kFQ+tGHS5NrVPeDMRWFQb7waESt8xOLfFGaGdgo=";
   };
 
   nativeBuildInputs = [ autoreconfHook autoconf-archive pkg-config ];
@@ -73,4 +73,4 @@ gccStdenv.mkDerivation rec {
     platforms = platforms.x86_64 ++ platforms.aarch64;
     maintainers = with maintainers; [ _1000101 ];
   };
-}
+})
