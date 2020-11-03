From: "alfianguide" <alfianguide@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] fixing dmenu-wayland not taking patches arg
Date: Tue, 03 Nov 2020 00:21:43 +0000
Message-ID: <102559.patch.03300fbd902e@nixpkgs.nixlore.dev>
In-Reply-To: <102559@nixpkgs.nixlore.dev>
References: <102559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102559/commits/03300fbd902e689168313d89d5539ebe93bf31ed
X-GitHub-Login: ahdyt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/dmenu/default.nix | 2 +-
 pkgs/top-level/all-packages.nix          | 6 ++----
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/dmenu/default.nix b/pkgs/applications/misc/dmenu/default.nix
index e4d0c82c4176..168746bd6bda 100644
--- a/pkgs/applications/misc/dmenu/default.nix
+++ b/pkgs/applications/misc/dmenu/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, libX11, libXinerama, libXft, zlib, patches ? [ ./xim.patch ] }:
+{ stdenv, fetchurl, libX11, libXinerama, libXft, zlib, patches }:
 
 stdenv.mkDerivation rec {
   name = "dmenu-4.9";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 514c96393fa3..f3f119314943 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20430,11 +20430,9 @@ in
   djview4 = pkgs.djview;
 
   dmenu = callPackage ../applications/misc/dmenu {
-    patches = config.dmenu.patches or [];
-  };
-  dmenu-wayland = callPackage ../applications/misc/dmenu/wayland.nix {
-    patches = config.dmenu.patches or [];
+    patches = config.dmenu.patches or [ ../applications/misc/dmenu/xim.patch ];
   };
+  dmenu-wayland = callPackage ../applications/misc/dmenu/wayland.nix {};
 
   dmensamenu = callPackage ../applications/misc/dmensamenu {
     inherit (python3Packages) buildPythonApplication requests;
