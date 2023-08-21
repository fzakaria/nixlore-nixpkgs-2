From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ioquake3: fix `preConfigure` phase
Date: Mon, 21 Aug 2023 20:01:38 +0000
Message-ID: <250604.patch.b2871a6ca8cf@nixpkgs.nixlore.dev>
In-Reply-To: <250604@nixpkgs.nixlore.dev>
References: <250604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250604/commits/b2871a6ca8cfb0e40f74bf004c0f292b9057a08b
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `makeFlags` doesn't do anything, using the local `Makefile.local` is actually working.
---
 pkgs/games/quake3/ioquake/Makefile.local | 6 ++++++
 pkgs/games/quake3/ioquake/default.nix    | 6 +++++-
 2 files changed, 11 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/games/quake3/ioquake/Makefile.local

diff --git a/pkgs/games/quake3/ioquake/Makefile.local b/pkgs/games/quake3/ioquake/Makefile.local
new file mode 100644
index 0000000000000..9f487970eabcd
--- /dev/null
+++ b/pkgs/games/quake3/ioquake/Makefile.local
@@ -0,0 +1,6 @@
+USE_CURL = 1
+USE_CURL_DLOPEN = 0
+USE_FREETYPE = 1
+USE_INTERNAL_LIBS = 0
+USE_OPENAL = 1
+USE_OPENAL_DLOPEN = 0
diff --git a/pkgs/games/quake3/ioquake/default.nix b/pkgs/games/quake3/ioquake/default.nix
index 7161b9474f24b..437b99ae34391 100644
--- a/pkgs/games/quake3/ioquake/default.nix
+++ b/pkgs/games/quake3/ioquake/default.nix
@@ -16,6 +16,7 @@
 , libjpeg
 , makeDesktopItem
 , freetype
+, mumble
 }:
 
 stdenv.mkDerivation {
@@ -47,11 +48,14 @@ stdenv.mkDerivation {
     libvorbis
     libjpeg
     freetype
+    mumble
   ];
 
   enableParallelBuilding = true;
 
-  makeFlags = [ "USE_INTERNAL_LIBS=0" "USE_FREETYPE=1" "USE_OPENAL_DLOPEN=0" "USE_CURL_DLOPEN=0" ];
+  preConfigure = ''
+    cp ${./Makefile.local} ./Makefile.local
+  '';
 
   installTargets = [ "copyfiles" ];
 
