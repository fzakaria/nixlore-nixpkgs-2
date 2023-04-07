From: "Manuel Mendez" <github@i.m.mmlb.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnat-bootstrap4: init
Date: Fri, 07 Apr 2023 17:55:54 +0000
Message-ID: <225191.patch.ad003f41c1f6@nixpkgs.nixlore.dev>
In-Reply-To: <225191@nixpkgs.nixlore.dev>
References: <225191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225191/commits/ad003f41c1f69bb3cf8cdfcb3d8b17becaf14adb
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly a partial revert of 6e6436963d558d89c5fb902f4b7a831323ecb9dc but
massaged to make it work with the current gnat-bootstrap/default.nix setup.
---
 .../compilers/gnat-bootstrap/default.nix        | 17 +++++++++++++++--
 pkgs/top-level/all-packages.nix                 |  1 +
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/gnat-bootstrap/default.nix b/pkgs/development/compilers/gnat-bootstrap/default.nix
index 162518adb56b..02bf0de69204 100644
--- a/pkgs/development/compilers/gnat-bootstrap/default.nix
+++ b/pkgs/development/compilers/gnat-bootstrap/default.nix
@@ -10,6 +10,16 @@ stdenv.mkDerivation(finalAttrs:
   let versionMap =
     let url = "https://github.com/alire-project/GNAT-FSF-builds/releases/download/gnat-${finalAttrs.version}/gnat-${stdenv.hostPlatform.system}-${finalAttrs.version}.tar.gz";
     in {
+    "4" = {
+      gccVersion = "4.1";
+      alireRevision = "";
+    } // {
+      x86_64-linux = {
+        upstreamTriplet = "x86_64-pc-linux-gnu";
+        url = "https://github.com/mmlb/nixpkgs-gnat-bootstrap/releases/download/v1.0.0/gnatboot-4.1-amd64.tar.bz2";
+        hash = "sha256-hqyUHBcMbbRHQZ6YoEsBLuYP6zjwaj7syzskRqR4YME=";
+      };
+    }.${stdenv.hostPlatform.system} or throwUnsupportedSystem;
     "11" = {
       gccVersion = "11.2.0";
       alireRevision = "4";
@@ -81,13 +91,16 @@ in {
   # PATH environment variable for the executable if its first argument does not
   # contain a slash, so we can just change the string to "sed" and zero the
   # other bytes.
-  + ''
-     sed -i "s,/usr/bin/sed,sed\x00\x00\x00\x00\x00\x00\x00\x00\x00," libexec/gcc/${upstreamTriplet}/${gccVersion}/install-tools/fixincl
+  + lib.optionalString (majorVersion > "4") ''
+    sed -i "s,/usr/bin/sed,sed\x00\x00\x00\x00\x00\x00\x00\x00\x00," libexec/gcc/${upstreamTriplet}/${gccVersion}/install-tools/fixincl
   '';
 
   installPhase = ''
     mkdir -p $out
     cp -ar * $out/
+  '' + lib.optionalString (majorVersion == "4") ''
+    mv $out/bin/gnatgcc_2wrap $out/bin/gnatgcc
+    ln -s $out/bin/gnatgcc $out/bin/gcc
   ''
 
   # So far with the Darwin gnat-bootstrap binary packages, there have been two
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d91b07108261..2e1e61583d6b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16178,6 +16178,7 @@ with pkgs;
   });
 
   gnat-bootstrap = gnat-bootstrap12;
+  gnat-bootstrap4 = wrapCC (callPackage ../development/compilers/gnat-bootstrap { majorVersion = "4"; });
   gnat-bootstrap11 = wrapCC (callPackage ../development/compilers/gnat-bootstrap { majorVersion = "11"; });
   gnat-bootstrap12 = wrapCCWith ({
     cc = callPackage ../development/compilers/gnat-bootstrap { majorVersion = "12"; };
