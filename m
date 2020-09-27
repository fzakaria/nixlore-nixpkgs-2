From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vifm: 0.10.1 -> 0.11
Date: Sun, 27 Sep 2020 02:35:41 +0000
Message-ID: <98905.patch.40b1a628b6c9@nixpkgs.nixlore.dev>
In-Reply-To: <98905@nixpkgs.nixlore.dev>
References: <98905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98905/commits/40b1a628b6c99e3fbc229d139a8da46d359a97d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/vifm/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/vifm/default.nix b/pkgs/applications/misc/vifm/default.nix
index d939beb443e1..b014543e8ceb 100644
--- a/pkgs/applications/misc/vifm/default.nix
+++ b/pkgs/applications/misc/vifm/default.nix
@@ -4,25 +4,25 @@
 , utillinux, file, which, groff
 
   # adds support for handling removable media (vifm-media). Linux only!
-, mediaSupport ? false, python3 ? null, udisks2 ? null, lib ? null 
+, mediaSupport ? false, python3 ? null, udisks2 ? null, lib ? null
 }:
 
 let isFullPackage = mediaSupport;
 in stdenv.mkDerivation rec {
   pname = if isFullPackage then "vifm-full" else "vifm";
-  version = "0.10.1";
+  version = "0.11";
 
   src = fetchurl {
     url = "https://github.com/vifm/vifm/releases/download/v${version}/vifm-${version}.tar.bz2";
-    sha256 = "0fyhxh7ndjn8fyjhj14ymkr3pjcs3k1xbs43g7xvvq85vdb6y04r";
+    sha256 = "0rqyd424y0g5b5basw2ybb60r9gar4f40d1xgzr3c2dsy4jpwvyh";
   };
 
   nativeBuildInputs = [ pkgconfig makeWrapper ];
   buildInputs = [ ncurses libX11 utillinux file which groff ];
 
   postFixup = let
-    path = lib.makeBinPath 
-      [ udisks2 
+    path = lib.makeBinPath
+      [ udisks2
         (python3.withPackages (p: [p.dbus-python]))
       ];
 
@@ -42,4 +42,3 @@ in stdenv.mkDerivation rec {
     updateWalker = true;
   };
 }
-
