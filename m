From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_019/100]_gnome.gnome-flashback:_3.44.0_=E2=86=92_3.45.1?=
Date: Sat, 23 Jul 2022 17:38:16 +0000
Message-ID: <182618.patch.c02afe7d1a97@nixpkgs.nixlore.dev>
In-Reply-To: <182618@nixpkgs.nixlore.dev>
References: <182618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182618/commits/c02afe7d1a9728880f9ae95a79d3b8dffa4a5686
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-flashback/-/compare/3.44.0...3.45.1

Changelog-Reviewed-By: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/desktops/gnome/misc/gnome-flashback/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome/misc/gnome-flashback/default.nix b/pkgs/desktops/gnome/misc/gnome-flashback/default.nix
index 4401915d40ba..292418b5e7fd 100644
--- a/pkgs/desktops/gnome/misc/gnome-flashback/default.nix
+++ b/pkgs/desktops/gnome/misc/gnome-flashback/default.nix
@@ -31,7 +31,7 @@
 }:
 let
   pname = "gnome-flashback";
-  version = "3.44.0";
+  version = "3.45.1";
 
   # From data/sessions/Makefile.am
   requiredComponentsCommon = enableGnomePanel:
@@ -62,7 +62,7 @@ let
 
     src = fetchurl {
       url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${name}.tar.xz";
-      sha256 = "sha256-HfCDgSfGJG7s2J0cUP+I/IKr9t47MGjlLd5JWkK9VQo=";
+      sha256 = "sha256-flUlRhAtuqH9f2t/JEYx53N+MSX1OkcBnRog+Jh0++U=";
     };
 
     # make .desktop Execs absolute
@@ -73,6 +73,11 @@ let
       -Exec=gnome-flashback
       +Exec=$out/bin/gnome-flashback
       END_PATCH
+
+      # The stable release has version 43, which compares lower than 43.alpha.
+      # https://gitlab.gnome.org/GNOME/gnome-flashback/-/issues/83
+      substituteInPlace configure configure.ac \
+        --replace "gnome-desktop-3.0 >= 43.alpha" "gnome-desktop-3.0 >= 43"
     '';
 
     postInstall = ''
