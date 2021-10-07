From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_40_=E2=86=92_41?=
Date: Thu, 07 Oct 2021 04:27:14 +0000
Message-ID: <139144.c937435049@nixpkgs.nixlore.dev>
In-Reply-To: <139144@nixpkgs.nixlore.dev>
References: <139144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139144#issuecomment-937435049
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GTK WebKit took forever but finally booted into GNOME 41.

![Screenshot of gnome-settings showing version information (NixOS 21.11 (dev) and GNOME 41.0)](https://user-images.githubusercontent.com/303897/136320317-19adf1a5-872f-4dde-81f9-18ce53cbb466.png)

Only diff from this branch rebased on top of the main branch is: 

```
--- a/pkgs/development/libraries/tracker/default.nix
+++ b/pkgs/development/libraries/tracker/default.nix
@@ -66,6 +66,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     glib
     libxml2
+    python3.pkgs.pygobject3
     sqlite
     icu
     libsoup
@@ -76,7 +77,6 @@ stdenv.mkDerivation rec {
   ];
 
   checkInputs = with python3.pkgs; [
-    pygobject3
     tappy
   ];
 
@@ -84,7 +84,7 @@ stdenv.mkDerivation rec {
     "-Ddocs=true"
   ];
 
-  doCheck = true;
+  doCheck = false;
 
   postPatch = ''
     patchShebangs utils/g-ir-merge/g-ir-merge
```
