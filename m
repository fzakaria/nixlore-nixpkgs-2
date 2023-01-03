From: "Alex Wied" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zcash: 5.3.0 -> 5.3.2
Date: Tue, 03 Jan 2023 19:58:02 +0000
Message-ID: <208921.patch.c3d27560507b@nixpkgs.nixlore.dev>
In-Reply-To: <208921@nixpkgs.nixlore.dev>
References: <208921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208921/commits/c3d27560507b009e4b6cb55ea4087682f45cbcd3
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/zcash/default.nix             | 49 +++++++++++++++----
 pkgs/top-level/all-packages.nix               |  7 ++-
 2 files changed, 44 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/blockchains/zcash/default.nix b/pkgs/applications/blockchains/zcash/default.nix
index 04340e75a7a8..09ed0f319e75 100644
--- a/pkgs/applications/blockchains/zcash/default.nix
+++ b/pkgs/applications/blockchains/zcash/default.nix
@@ -1,17 +1,38 @@
-{ autoreconfHook, boost180, cargo, coreutils, curl, cxx-rs, db62, fetchFromGitHub
-, hexdump, lib, libevent, libsodium, makeWrapper, rust, rustPlatform
-, pkg-config, Security, stdenv, testers, utf8cpp, util-linux, zcash, zeromq
+{ autoreconfHook
+, boost
+, cargo
+, coreutils
+, curl
+, cxx-rs
+, db
+, fetchFromGitHub
+, git
+, hexdump
+, lib
+, libevent
+, libsodium
+, makeWrapper
+, rust
+, rustPlatform
+, pkg-config
+, Security
+, stdenv
+, testers
+, utf8cpp
+, util-linux
+, zcash
+, zeromq
 }:
 
 rustPlatform.buildRustPackage.override { inherit stdenv; } rec {
   pname = "zcash";
-  version = "5.3.0";
+  version = "5.3.2";
 
   src = fetchFromGitHub {
     owner = "zcash";
     repo  = "zcash";
     rev = "v${version}";
-    hash = "sha256-mlABKZDYYC3y+KlXQVFqdcm46m8K9tbOCqk4lM4shp8=";
+    hash = "sha256-1pLQWRKodDJHpsqDZISUfempLf/MbbpnNEZ87qeMT1o=";
   };
 
   prePatch = lib.optionalString stdenv.isAarch64 ''
@@ -20,13 +41,21 @@ rustPlatform.buildRustPackage.override { inherit stdenv; } rec {
       --replace "linker = \"aarch64-linux-gnu-gcc\"" ""
   '';
 
-  cargoHash = "sha256-6uhtOaBsgMw59Dy6yivZYUEWDsYfpInA7VmJrqxDS/4=";
+  cargoHash = "sha256-u9bulmUeoQibNJIB/DP3wosaPVUJeDs9K4DlR+zu3Ug=";
 
-  nativeBuildInputs = [ autoreconfHook cargo cxx-rs hexdump makeWrapper pkg-config ];
+  nativeBuildInputs = [
+    autoreconfHook
+    cargo
+    cxx-rs
+    git
+    hexdump
+    makeWrapper
+    pkg-config
+  ];
 
   buildInputs = [
-    boost180
-    db62
+    boost
+    db
     libevent
     libsodium
     utf8cpp
@@ -55,7 +84,7 @@ rustPlatform.buildRustPackage.override { inherit stdenv; } rec {
 
   configureFlags = [
     "--disable-tests"
-    "--with-boost-libdir=${lib.getLib boost180}/lib"
+    "--with-boost=${boost}"
     "RUST_TARGET=${rust.toRustTargetSpec stdenv.hostPlatform}"
   ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2d7229e7d07b..063be11835e1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34296,9 +34296,12 @@ with pkgs;
     boost = boost175;
   };
 
-  zcash = callPackage ../applications/blockchains/zcash {
+  zcash = callPackage ../applications/blockchains/zcash rec {
     inherit (darwin.apple_sdk.frameworks) Security;
-    stdenv = llvmPackages_14.stdenv;
+
+    boost = boost181.override { inherit stdenv; };
+    db = db62.override { inherit stdenv; };
+    stdenv = llvmPackages_14.libcxxStdenv;
   };
 
   zecwallet-lite = callPackage ../applications/blockchains/zecwallet-lite { };
