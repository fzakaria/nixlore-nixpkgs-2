From: "Jonathan Dickinson" <jcdickinson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] _1password-gui: 8.1.1 -> 8.2.0
Date: Thu, 02 Sep 2021 03:22:53 +0000
Message-ID: <136436.patch.232eb75f4957@nixpkgs.nixlore.dev>
In-Reply-To: <136436@nixpkgs.nixlore.dev>
References: <136436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136436/commits/232eb75f4957650daaf3a92eaf0a13eb8ac6c183
X-GitHub-Login: jcdickinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump version and hash. `alsa-lib` needed to be updated to `alsaLib`.
---
 pkgs/applications/misc/1password-gui/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
index 0803b495b2fa..1273f380fa65 100644
--- a/pkgs/applications/misc/1password-gui/default.nix
+++ b/pkgs/applications/misc/1password-gui/default.nix
@@ -2,7 +2,7 @@
 , stdenv
 , fetchurl
 , makeWrapper
-, alsa-lib
+, alsaLib
 , at-spi2-atk
 , at-spi2-core
 , atk
@@ -33,11 +33,11 @@
 }:
 stdenv.mkDerivation rec {
   pname = "1password";
-  version = "8.1.1";
+  version = "8.2.0";
 
   src = fetchurl {
     url = "https://downloads.1password.com/linux/tar/stable/x86_64/1password-${version}.x64.tar.gz";
-    sha256 = "0y39sfhj9xrgprh01i9apzfkqzm6pdhjc8x59x5p5djjjvxbcwmy";
+    sha256 = "517813056c8ad4d32a865b0ecd20613ce3e268b1cefdd28bb74921aaf6ded7c2";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
 
   installPhase =
     let rpath = lib.makeLibraryPath [
-      alsa-lib
+      alsaLib
       at-spi2-atk
       at-spi2-core
       atk
@@ -112,7 +112,7 @@ stdenv.mkDerivation rec {
     description = "Multi-platform password manager";
     homepage = "https://1password.com/";
     license = licenses.unfree;
-    maintainers = with maintainers; [ timstott savannidgerinel ];
+    maintainers = with maintainers; [ timstott savannidgerinel jcdickinson ];
     platforms = [ "x86_64-linux" ];
   };
 }
