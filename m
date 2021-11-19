From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libretro: enable parallel building on mame, mame2015 and mame2016
Date: Fri, 19 Nov 2021 02:49:28 +0000
Message-ID: <146575.patch.a3ae8de08fa2@nixpkgs.nixlore.dev>
In-Reply-To: <146575@nixpkgs.nixlore.dev>
References: <146575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146575/commits/a3ae8de08fa29c04db3beec5f1d2b4f7b5bf7180
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/retroarch/cores.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/misc/emulators/retroarch/cores.nix b/pkgs/misc/emulators/retroarch/cores.nix
index c7b94e29589a..d100ee68bd54 100644
--- a/pkgs/misc/emulators/retroarch/cores.nix
+++ b/pkgs/misc/emulators/retroarch/cores.nix
@@ -435,6 +435,8 @@ in
       mkdir -p 3rdparty/genie/build/gmake.linux/obj/Release/src/host/lua-5.3.0/src
     '';
     makefile = "Makefile.libretro";
+
+    enableParallelBuilding = true;
   };
 
   mame2000 = mkLibRetroCore {
@@ -474,6 +476,7 @@ in
     extraNativeBuildInputs = [ python27 ];
     extraBuildInputs = [ alsa-lib ];
     makefile = "Makefile";
+    enableParallelBuilding = true;
   };
 
   mame2016 = mkLibRetroCore {
@@ -494,6 +497,7 @@ in
       # make -C 3rdparty/genie/build/gmake.linux -f genie.make obj/Release/src/host/lua-5.3.0/src/lgc.o
       mkdir -p 3rdparty/genie/build/gmake.linux/obj/Release/src/host/lua-5.3.0/src
     '';
+    enableParallelBuilding = true;
   };
 
   mesen = mkLibRetroCore {
