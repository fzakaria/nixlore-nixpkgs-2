From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.numcodecs: put optional-dependencies in passthru
Date: Sun, 13 Dec 2026 12:22:38 +0000
Message-ID: <601825.patch.0e052000ea0b@nixpkgs.nixlore.dev>
In-Reply-To: <601825@nixpkgs.nixlore.dev>
References: <601825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601825/commits/0e052000ea0bb87c93cc4d05b2576d46fef8a421
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/numcodecs/default.nix         | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/numcodecs/default.nix b/pkgs/development/python-modules/numcodecs/default.nix
index ef6f77ba48fe..7065854a2970 100644
--- a/pkgs/development/python-modules/numcodecs/default.nix
+++ b/pkgs/development/python-modules/numcodecs/default.nix
@@ -50,12 +50,14 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
-  optional-dependencies = {
-    crc32c = [ crc32c ];
-    google_crc32c = [ google-crc32c ];
-    msgpack = [ msgpack ];
-    pcodec = [ pcodec ];
-    # zfpy = [ zfpy ];
+  passthru = {
+    optional-dependencies = {
+      crc32c = [ crc32c ];
+      google_crc32c = [ google-crc32c ];
+      msgpack = [ msgpack ];
+      pcodec = [ pcodec ];
+      # zfpy = [ zfpy ];
+    };
   };
 
   preBuild = lib.optionalString (stdenv.hostPlatform.isx86 && !stdenv.hostPlatform.avx2Support) ''
@@ -68,7 +70,7 @@ buildPythonPackage rec {
     pyzstd
     zstd
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues passthru.optional-dependencies;
 
   disabledTestPaths = [
     # https://github.com/zarr-developers/numcodecs/issues/815
