From: "Elian Doran" <contact@eliandoran.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keeweb: fix open and save dialog crash (wrap GSettings)
Date: Wed, 29 Dec 2021 00:14:02 +0000
Message-ID: <152527.patch.c13224a08cc1@nixpkgs.nixlore.dev>
In-Reply-To: <152527@nixpkgs.nixlore.dev>
References: <152527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152527/commits/c13224a08cc1772bbda9cc021b0a895b3f02c7ff
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/keeweb/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/keeweb/default.nix b/pkgs/applications/misc/keeweb/default.nix
index 40b176b0fb8b..013e393d59d1 100644
--- a/pkgs/applications/misc/keeweb/default.nix
+++ b/pkgs/applications/misc/keeweb/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, appimageTools, undmg, libsecret, libxshmfence }:
+{ lib, stdenv, fetchurl, appimageTools, undmg, libsecret, libxshmfence, gsettings-desktop-schemas, gtk3 }:
 let
   pname = "keeweb";
   version = "1.18.6";
@@ -38,6 +38,11 @@ let
 
     extraPkgs = pkgs: with pkgs; [ libsecret libxshmfence ];
 
+    profile = ''
+      export LC_ALL=C.UTF-8
+      export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS
+    '';
+
     extraInstallCommands = ''
       mv $out/bin/{${name},${pname}}
       install -Dm644 ${appimageContents}/keeweb.desktop -t $out/share/applications
