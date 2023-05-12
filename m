From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zeromq: add openpgm support
Date: Fri, 12 May 2023 03:52:49 +0000
Message-ID: <231403.patch.4401bffe2d4f@nixpkgs.nixlore.dev>
In-Reply-To: <231403@nixpkgs.nixlore.dev>
References: <231403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231403/commits/4401bffe2d4fd94003df1261c83b4f3f3e93e594
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/zeromq/4.x.nix | 34 +++++++++++++++++++++--
 1 file changed, 31 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/zeromq/4.x.nix b/pkgs/development/libraries/zeromq/4.x.nix
index b37dfbdd7077..8c3970abd7c0 100644
--- a/pkgs/development/libraries/zeromq/4.x.nix
+++ b/pkgs/development/libraries/zeromq/4.x.nix
@@ -1,4 +1,5 @@
-{ lib, stdenv, fetchFromGitHub, cmake, asciidoc, pkg-config, libsodium
+{ lib, stdenv, fetchFromGitHub, fetchpatch, cmake, asciidoc, pkg-config, libsodium
+, enableOpenPGM ? true, openpgm
 , enableDrafts ? false }:
 
 stdenv.mkDerivation rec {
@@ -12,12 +13,39 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-epOEyHOswUGVwzz0FLxhow/zISmZHxsIgmpOV8C8bQM=";
   };
 
+  patches =
+    # There is a bug in the CMakeLists.txt file where it doesn't
+    # correctly link to OpenPGM even if enabled:
+    # https://github.com/zeromq/libzmq/pull/4546
+    #
+    # This patch will likely need to be removed next time the zeromq version
+    # is bumped.
+    lib.optional enableOpenPGM
+      (fetchpatch {
+        url = "https://github.com/zeromq/libzmq/commit/5381be6c71f2a34fea40a29c12e3f6f8dcf3bad2.patch";
+        hash = "sha256-Wnmu0tlV3nWsnYWuXn6RtzVLNeHHTutnlPKGmZqV+oc=";
+      });
+
   nativeBuildInputs = [ cmake asciidoc pkg-config ];
-  buildInputs = [ libsodium ];
+  buildInputs =
+    [ libsodium ] ++
+    lib.optional enableOpenPGM openpgm;
 
   doCheck = false; # fails all the tests (ctest)
 
-  cmakeFlags = lib.optional enableDrafts "-DENABLE_DRAFTS=ON";
+  cmakeFlags =
+    lib.optional enableDrafts "-DENABLE_DRAFTS=ON" ++
+    lib.optional enableOpenPGM "-DWITH_OPENPGM=ON";
+
+  preConfigure =
+    # zeromq-4.3.4 is setup to compile against openpgm-5.2, but openpgm-5.3 is
+    # currently in Nixpkgs.  This line lists the restriction on 5.3 in the
+    # CmakeLists.txt file.
+    #
+    # This can likely be removed on the next zeromq version bump.
+    lib.optionalString enableOpenPGM ''
+      substituteInPlace CMakeLists.txt --replace 'openpgm-5.2' 'openpgm-5.3'
+    '';
 
   meta = with lib; {
     branch = "4";
