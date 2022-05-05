From: "Michael Livshin" <repo@cmm.kakpryg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zerotierone: 1.8.4 -> 1.8.9
Date: Thu, 05 May 2022 19:08:53 +0000
Message-ID: <171698.patch.fc9ca5c322ed@nixpkgs.nixlore.dev>
In-Reply-To: <171698@nixpkgs.nixlore.dev>
References: <171698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171698/commits/fc9ca5c322ed4b4e0ff2dc226fc162907ebd8938
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/zerotierone/default.nix | 53 +++++++++++++++----
 1 file changed, 44 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/networking/zerotierone/default.nix b/pkgs/tools/networking/zerotierone/default.nix
index 3062befe2d3b..ffa4223d9519 100644
--- a/pkgs/tools/networking/zerotierone/default.nix
+++ b/pkgs/tools/networking/zerotierone/default.nix
@@ -1,16 +1,38 @@
-{ lib, stdenv, buildPackages, fetchFromGitHub, openssl, lzo, zlib, iproute2, ronn }:
+{ lib
+, stdenv
+, rustPlatform
+, fetchFromGitHub
+, fetchurl
 
-stdenv.mkDerivation rec {
-  pname = "zerotierone";
-  version = "1.8.4";
+, buildPackages
+, iproute2
+, lzo
+, openssl
+, pkg-config
+, ronn
+, zlib
+}:
+
+let
+  version = "1.8.9";
+
+  owner = "zerotier";
+  repo = "ZeroTierOne";
 
   src = fetchFromGitHub {
-    owner = "zerotier";
-    repo = "ZeroTierOne";
+    inherit owner repo;
     rev = version;
-    sha256 = "sha256-aM0FkcrSd5dEJVdJryIGuyWNFwvKH0SBfOuy4dIMK4A=";
+    sha256 = "sha256-N1VqzjaFJRJiSG4qHqRy4Fs8TlkUqyDoq0/3JQdGwfA=";
   };
 
+  lockFile = fetchurl {
+    url = "https://raw.githubusercontent.com/${owner}/${repo}/${version}/zeroidc/Cargo.lock";
+    sha256 = "sha256:1lczzz7dhdfagrxa4yr9ivbkdfb9i85cp6q5s7mmwijcfcax3z6b";
+  };
+in stdenv.mkDerivation {
+  pname = "zerotierone";
+  inherit version src;
+
   preConfigure = ''
     patchShebangs ./doc/build.sh
     substituteInPlace ./doc/build.sh \
@@ -20,9 +42,22 @@ stdenv.mkDerivation rec {
       --replace 'armv5' 'armv6'
   '';
 
+  cargoDeps = rustPlatform.importCargoLock { inherit lockFile; };
+  postPatch = "cp ${lockFile} Cargo.lock";
 
-  nativeBuildInputs = [ ronn ];
-  buildInputs = [ openssl lzo zlib iproute2 ];
+  nativeBuildInputs = [
+    pkg-config
+    ronn
+    rustPlatform.cargoSetupHook
+    rustPlatform.rust.cargo
+    rustPlatform.rust.rustc
+  ];
+  buildInputs = [
+    iproute2
+    lzo
+    openssl
+    zlib
+  ];
 
   enableParallelBuilding = true;
 
