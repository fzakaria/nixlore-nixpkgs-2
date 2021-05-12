From: "fortuneteller2k" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xplr: add missing darwin dependencies
Date: Wed, 12 May 2021 02:26:25 +0000
Message-ID: <122668.patch.9250228ad9b9@nixpkgs.nixlore.dev>
In-Reply-To: <122668@nixpkgs.nixlore.dev>
References: <122668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122668/commits/9250228ad9b9bde95dd474caa3c0ccd5c6f40c76
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xplr/default.nix | 7 +++++--
 pkgs/top-level/all-packages.nix         | 4 +++-
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/xplr/default.nix b/pkgs/applications/misc/xplr/default.nix
index f32aa8456e2a..23a1a4e6faf5 100644
--- a/pkgs/applications/misc/xplr/default.nix
+++ b/pkgs/applications/misc/xplr/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, rustPlatform, fetchFromGitHub, libiconv }:
+{ lib, stdenv, rustPlatform, fetchFromGitHub, CoreServices, libiconv }:
 
 rustPlatform.buildRustPackage rec {
   pname = "xplr";
@@ -11,7 +11,10 @@ rustPlatform.buildRustPackage rec {
     sha256 = "00kmmdwwf9cll25bkszgin2021ggf9b28jlcpicin5kgw4iwlhkj";
   };
 
-  buildInputs = lib.optional stdenv.isDarwin libiconv;
+  buildInputs = lib.optionals stdenv.isDarwin [
+    CoreServices
+    libiconv
+  ];
 
   cargoSha256 = "1j43vwb885h355wdmjijz1qpkqn1dmb93hwi6vc035vkbbxs1g4r";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 08a00ac40948..1d94e894d616 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9422,7 +9422,9 @@ in
 
   xe = callPackage ../tools/system/xe { };
 
-  xplr = callPackage ../applications/misc/xplr {};
+  xplr = callPackage ../applications/misc/xplr {
+    inherit (darwin.apple_sdk.frameworks) CoreServices;
+  };
 
   testdisk = libsForQt5.callPackage ../tools/system/testdisk { };
 
