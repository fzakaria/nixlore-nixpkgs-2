From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ubootTools: fix cross-compile
Date: Tue, 03 Oct 2023 02:42:17 +0000
Message-ID: <258701.patch.1b6f79e13727@nixpkgs.nixlore.dev>
In-Reply-To: <258701@nixpkgs.nixlore.dev>
References: <258701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258701/commits/1b6f79e137273fcb04fedca1dcdd3b467975c0dd
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mkimage tool requires openssl for the host platform.
---
 pkgs/misc/uboot/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 4d47bb404b57..9f8548709797 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -57,6 +57,8 @@ let
 
     nativeBuildInputs = [
       ncurses # tools/kwboot
+      libuuid # tools/mkeficapsule
+      gnutls # tools/mkeficapsule
       bc
       bison
       flex
@@ -71,11 +73,7 @@ let
     ];
     depsBuildBuild = [ buildPackages.stdenv.cc ];
 
-    buildInputs = [
-      ncurses # tools/kwboot
-      libuuid # tools/mkeficapsule
-      gnutls # tools/mkeficapsule
-    ];
+    strictDeps = true;
 
     hardeningDisable = [ "all" ];
 
@@ -131,6 +129,13 @@ in {
 
     outputs = [ "out" "man" ];
 
+    buildInputs = [
+      ncurses # tools/kwboot
+      libuuid # tools/mkeficapsule
+      gnutls # tools/mkeficapsule
+      openssl # tools/mkimage
+    ];
+
     postInstall = ''
       installManPage doc/*.1
     '';
