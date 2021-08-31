From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libspng: enable tests
Date: Tue, 31 Aug 2021 08:53:34 +0000
Message-ID: <136274.patch.98c880547029@nixpkgs.nixlore.dev>
In-Reply-To: <136274@nixpkgs.nixlore.dev>
References: <136274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136274/commits/98c8805470299892fc118a17cbcc04e50b17784e
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/libspng/default.nix | 36 ++++++++++++++++---
 1 file changed, 32 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libspng/default.nix b/pkgs/development/libraries/libspng/default.nix
index 3ca8e2d2904d..798a99371804 100644
--- a/pkgs/development/libraries/libspng/default.nix
+++ b/pkgs/development/libraries/libspng/default.nix
@@ -1,4 +1,13 @@
-{ lib, fetchFromGitHub, stdenv, zlib, ninja, meson, pkg-config }:
+{ lib
+, fetchFromGitHub
+, stdenv
+, zlib
+, ninja
+, meson
+, pkg-config
+, cmake
+, libpng
+}:
 
 stdenv.mkDerivation rec {
   pname = "libspng";
@@ -11,13 +20,32 @@ stdenv.mkDerivation rec {
     sha256 = "0n91mr06sr34cqq91738251iaw21h5c4jgjpn0kqfx69ywxcl9fj";
   };
 
+  doCheck = true;
+
   mesonBuildType = "release";
 
+  mesonFlags = [
+    # this is required to enable testing
+    # https://github.com/randy408/libspng/blob/bc383951e9a6e04dbc0766f6737e873e0eedb40b/tests/README.md#testing
+    "-Ddev_build=true"
+  ];
+
   outputs = [ "out" "dev" ];
-  outputBin = "dev";
 
-  buildInputs = [ pkg-config zlib ];
-  nativeBuildInputs = [ ninja meson ];
+  checkInputs = [
+    cmake
+    libpng
+  ];
+
+  buildInputs = [
+    pkg-config
+    zlib
+  ];
+
+  nativeBuildInputs = [
+    ninja
+    meson
+  ];
 
   meta = with lib; {
     description = "Simple, modern libpng alternative";
