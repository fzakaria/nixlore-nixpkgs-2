From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sentencepiece: remove static library from the output
Date: Mon, 05 Oct 2020 18:54:22 +0000
Message-ID: <99645.patch.77e905914a5a@nixpkgs.nixlore.dev>
In-Reply-To: <99645@nixpkgs.nixlore.dev>
References: <99645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99645/commits/77e905914a5abb3c7b4039e61fafedd6ec3a73ee
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, sentencepiece does provide a CMake option to disable
static builds. So just remove it from the output, unless static builds
are enabled.
---
 .../libraries/sentencepiece/default.nix            | 14 +++++++++++---
 pkgs/top-level/static.nix                          |  3 +++
 2 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/sentencepiece/default.nix b/pkgs/development/libraries/sentencepiece/default.nix
index 412268654213..7a630fded850 100644
--- a/pkgs/development/libraries/sentencepiece/default.nix
+++ b/pkgs/development/libraries/sentencepiece/default.nix
@@ -1,9 +1,9 @@
-{ lib
+{ stdenv
 , fetchFromGitHub
-, stdenv
 , cmake
 , gperftools
 
+, enableStatic ? false
 , withGPerfTools ? true
 }:
 
@@ -18,7 +18,15 @@ stdenv.mkDerivation rec {
     sha256 = "1yg55h240iigjaii0k70mjb4sh3mgg54rp2sz8bx5glnsjwys5s3";
   };
 
-  nativeBuildInputs = [ cmake ] ++ lib.optional withGPerfTools gperftools;
+  nativeBuildInputs = [ cmake ] ++ stdenv.lib.optional withGPerfTools gperftools;
+
+  cmakeFlags = [
+    "-DSPM_ENABLE_SHARED=${if enableStatic then "OFF" else "ON"}"
+  ];
+
+  postInstall = stdenv.lib.optionalString (!enableStatic) ''
+    rm $out/lib/*.a
+  '';
 
   outputs = [ "bin" "dev" "out" ];
 
diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index 865e5cf2900e..f950e75daceb 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -281,6 +281,9 @@ in {
   python39 = super.python39.override { static = true; };
   python3Minimal = super.python3Minimal.override { static = true; };
 
+  sentencepiece = super.sentencepiece.override {
+    enableStatic =  true;
+  };
 
   libev = super.libev.override { static = true; };
 
