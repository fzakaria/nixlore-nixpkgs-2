From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exiv2: re-enable split outputs
Date: Thu, 10 Sep 2020 20:36:44 +0000
Message-ID: <97705.patch.8060ecb97d39@nixpkgs.nixlore.dev>
In-Reply-To: <97705@nixpkgs.nixlore.dev>
References: <97705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97705/commits/8060ecb97d397a37ad39dccd7102059bfc450981
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs an extra patch to fix CMake config.

This reverts commit f8f840f6643b6f3e189efce119141ccb9386c45d.
---
 pkgs/development/libraries/exiv2/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/exiv2/default.nix b/pkgs/development/libraries/exiv2/default.nix
index b79415894b3e..a9c66709dba6 100644
--- a/pkgs/development/libraries/exiv2/default.nix
+++ b/pkgs/development/libraries/exiv2/default.nix
@@ -17,9 +17,7 @@ stdenv.mkDerivation rec {
   pname = "exiv2";
   version = "0.27.3";
 
-  # Disabled since splitting the outputs leads to issues, see
-  # https://github.com/NixOS/nixpkgs/pull/97161#issuecomment-689426419
-  # outputs = [ "out" "dev" "doc" "man" ];
+  outputs = [ "out" "dev" "doc" "man" ];
 
   src = fetchFromGitHub {
     owner = "exiv2";
@@ -39,10 +37,14 @@ stdenv.mkDerivation rec {
     # Use correct paths with multiple outputs
     # https://github.com/Exiv2/exiv2/pull/1275
     (fetchpatch {
-      name = "cmake-fix-aarch64.patch";
       url = "https://github.com/Exiv2/exiv2/commit/48f2c9dbbacc0ef84c8ebf4cb1a603327f0b8750.patch";
       sha256 = "vjB3+Ld4c/2LT7nq6uatYwfHTh+HeU5QFPFXuNLpIPA=";
     })
+    # https://github.com/Exiv2/exiv2/pull/1294
+    (fetchpatch {
+      url = "https://github.com/Exiv2/exiv2/commit/306c8a6fd4ddd70e76043ab255734720829a57e8.patch";
+      sha256 = "0D/omxYxBPGUu3uSErlf48dc6Ukwc2cEN9/J3e7a9eU=";
+    })
   ];
 
   nativeBuildInputs = [
