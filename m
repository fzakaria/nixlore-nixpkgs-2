From: "Emily Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/35] minimal-bootstrap: be more explicit when declaring "system"
Date: Mon, 24 Apr 2023 05:08:14 +0000
Message-ID: <227914.patch.7ed2e9a660ac@nixpkgs.nixlore.dev>
In-Reply-To: <227914@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914/commits/7ed2e9a660ac450cc990343f4f9e9eebc2d55743
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/default.nix        | 4 +---
 .../linux/minimal-bootstrap/stage0-posix/default.nix        | 1 -
 .../linux/minimal-bootstrap/stage0-posix/hex0.nix           | 3 +--
 .../linux/minimal-bootstrap/stage0-posix/kaem/default.nix   | 3 +--
 .../linux/minimal-bootstrap/stage0-posix/kaem/minimal.nix   | 3 +--
 .../stage0-posix/mescc-tools-extra/default.nix              | 3 +--
 .../minimal-bootstrap/stage0-posix/mescc-tools/default.nix  | 5 ++---
 .../minimal-bootstrap/stage0-posix/stage0-posix-x86.nix     | 3 +--
 .../linux/minimal-bootstrap/stage0-posix/utils.nix          | 6 +++---
 9 files changed, 11 insertions(+), 20 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 4195397700e2..e6d5efbd6278 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -6,10 +6,8 @@
 lib.makeScope newScope (self: with self; {
   callPackage = self.callPackage;
 
-  inherit (stdenv.hostPlatform) system;
-
   fetchurl = import ../../../build-support/fetchurl/boot.nix {
-    inherit system;
+    inherit (stdenv.buildPlatform) system;
   };
 
   inherit (callPackage ./stage0-posix { }) kaem m2libc mescc-tools mescc-tools-extra writeTextFile writeText runCommand;
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix
index b8d79bde939b..beed65c4c127 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix
@@ -1,5 +1,4 @@
 { lib
-, system
 , newScope
 }:
 
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/hex0.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/hex0.nix
index 84d4823a4afd..8b8bca9ac962 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/hex0.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/hex0.nix
@@ -1,11 +1,10 @@
 { lib
 , derivationWithMeta
-, system
 , src
 , version
 }:
 derivationWithMeta {
-  inherit system version;
+  inherit version;
   pname = "hex0";
   builder = "${src}/bootstrap-seeds/POSIX/x86/hex0-seed";
   args = [
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default.nix
index 0db34b0638b4..2af660ad7a44 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default.nix
@@ -1,5 +1,4 @@
 { lib
-, system
 , derivationWithMeta
 , kaem-unwrapped
 , mescc-tools-extra
@@ -9,7 +8,7 @@
 # Once mescc-tools-extra is available we can install kaem at /bin/kaem
 # to make it findable in environments
 derivationWithMeta {
-  inherit system version kaem-unwrapped;
+  inherit version kaem-unwrapped;
   pname = "kaem";
   builder = kaem-unwrapped;
   args = [
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/minimal.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/minimal.nix
index 9561226ea3f3..2fa1cefd7227 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/minimal.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/minimal.nix
@@ -1,12 +1,11 @@
 { lib
 , derivationWithMeta
-, system
 , src
 , hex0
 , version
 }:
 derivationWithMeta {
-  inherit system version;
+  inherit version;
   pname = "kaem-minimal";
   builder = hex0;
   args = [
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools-extra/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools-extra/default.nix
index a3958f3ce952..2d8c2a5334d6 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools-extra/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools-extra/default.nix
@@ -1,5 +1,4 @@
 { lib
-, system
 , derivationWithMeta
 , kaem-unwrapped
 , mescc-tools
@@ -7,7 +6,7 @@
 , version
 }:
 derivationWithMeta {
-  inherit system version src mescc-tools;
+  inherit version src mescc-tools;
   pname = "mescc-tools-extra";
   builder = kaem-unwrapped;
   args = [
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools/default.nix
index 1cdef7729f0f..51748bdc4cdf 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools/default.nix
@@ -1,5 +1,4 @@
 { lib
-, system
 , derivationWithMeta
 , kaem-unwrapped
 , M1
@@ -61,7 +60,7 @@ let
             -o ''${out}
         '')
       ];
-      inherit system version M1 M2 blood-elf-0 hex2 m2libc src ARCH BLOOD_FLAG BASE_ADDRESS ENDIAN_FLAG;
+      inherit version M1 M2 blood-elf-0 hex2 m2libc src ARCH BLOOD_FLAG BASE_ADDRESS ENDIAN_FLAG;
 
 
     };
@@ -79,7 +78,7 @@ derivationWithMeta {
     "--file"
     ./build.kaem
   ];
-  inherit system version M1 M2 blood-elf-0 hex2 mkdir cp chmod replace m2libc src ARCH BLOOD_FLAG BASE_ADDRESS ENDIAN_FLAG;
+  inherit version M1 M2 blood-elf-0 hex2 mkdir cp chmod replace m2libc src ARCH BLOOD_FLAG BASE_ADDRESS ENDIAN_FLAG;
 
   meta = with lib; {
     description = "Collection of tools written for use in bootstrapping";
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/stage0-posix-x86.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/stage0-posix-x86.nix
index ab831cb5ac7e..ae697a1caa92 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/stage0-posix-x86.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/stage0-posix-x86.nix
@@ -29,7 +29,6 @@
 
 { lib
 , derivationWithMeta
-, system
 , hex0
 , m2libc
 , src
@@ -40,7 +39,7 @@ rec {
 
   run = pname: builder: args:
     derivationWithMeta {
-      inherit system pname version builder args;
+      inherit pname version builder args;
 
       meta = with lib; {
         description = "Collection of tools written for use in bootstrapping";
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/utils.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/utils.nix
index bf3d34b96b0a..62a247a53551 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/utils.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/utils.nix
@@ -1,6 +1,5 @@
 { lib
 , stdenv
-, system
 , callPackage
 , fetchurl
 , kaem
@@ -25,6 +24,7 @@ rec {
       validity.handled
       ({ inherit meta passthru; } // passthru)
       (derivation ({
+        inherit (stdenv.buildPlatform) system;
         inherit (meta) name;
       } // (builtins.removeAttrs attrs [ "meta" "passthru" ])));
 
@@ -37,7 +37,7 @@ rec {
     , preferLocalBuild ? true
     }:
     derivationWithMeta {
-      inherit system name text executable allowSubstitutes preferLocalBuild;
+      inherit name text executable allowSubstitutes preferLocalBuild;
       passAsFile = [ "text" ];
 
       builder = kaem-unwrapped;
@@ -67,7 +67,7 @@ rec {
 
   runCommand = name: env: buildCommand:
     derivationWithMeta ({
-      inherit name system;
+      inherit name;
 
       builder = "${kaem}/bin/kaem";
       args = [
