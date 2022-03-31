From: "ilkecan" <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome.evince: add flag for the nautilus extension
Date: Thu, 31 Mar 2022 23:40:54 +0000
Message-ID: <166732.patch.3d9e9c127e4b@nixpkgs.nixlore.dev>
In-Reply-To: <166732@nixpkgs.nixlore.dev>
References: <166732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166732/commits/3d9e9c127e4ba4fa86aa55fee23149eb25d99b8c
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/core/evince/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome/core/evince/default.nix b/pkgs/desktops/gnome/core/evince/default.nix
index 18451ce239f7..870bc553cd3e 100644
--- a/pkgs/desktops/gnome/core/evince/default.nix
+++ b/pkgs/desktops/gnome/core/evince/default.nix
@@ -39,6 +39,7 @@
 , libgxps
 , supportXPS ? true # Open XML Paper Specification via libgxps
 , withLibsecret ? true
+, enableNautilus ? false
 }:
 
 stdenv.mkDerivation rec {
@@ -102,15 +103,18 @@ stdenv.mkDerivation rec {
     gst-plugins-bad
     gst-plugins-ugly
     gst-libav
-  ]);
+  ]) ++ lib.optionals enableNautilus [
+    gnome.nautilus
+  ];
 
   mesonFlags = [
-    "-Dnautilus=false"
     "-Dps=enabled"
   ] ++ lib.optionals (!withLibsecret) [
     "-Dkeyring=disabled"
   ] ++ lib.optionals (!supportMultimedia) [
     "-Dmultimedia=disabled"
+  ] ++ lib.optionals (!enableNautilus) [
+    "-Dnautilus=false"
   ];
 
   NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
