From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/23] garage: fix build, little cleanup
Date: Wed, 14 Jun 2023 23:33:52 +0000
Message-ID: <237849.patch.52ef77a9688b@nixpkgs.nixlore.dev>
In-Reply-To: <237849@nixpkgs.nixlore.dev>
References: <237849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237849/commits/52ef77a9688b01a45e0598933d070ab85e4c7247
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/garage/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index c783e2275d3a..b98b4a71144c 100644
--- a/pkgs/tools/filesystems/garage/default.nix
+++ b/pkgs/tools/filesystems/garage/default.nix
@@ -1,5 +1,5 @@
-{ lib, stdenv, rustPlatform, fetchFromGitea, openssl, pkg-config, protobuf
-, cacert, testers, Security, garage, nixosTests }:
+{ lib, stdenv, rustPlatform, fetchFromGitea, libsodium, openssl, pkg-config, protobuf, zstd
+, cacert, Security, garage, nixosTests }:
 let
   generic = { version, sha256, cargoSha256, eol ? false, broken ? false }: rustPlatform.buildRustPackage {
     pname = "garage";
@@ -18,7 +18,9 @@ let
     nativeBuildInputs = [ protobuf pkg-config ];
 
     buildInputs = [
+      libsodium
       openssl
+      zstd
     ] ++ lib.optional stdenv.isDarwin Security;
 
     checkInputs = [
@@ -62,7 +64,7 @@ let
       homepage = "https://garagehq.deuxfleurs.fr";
       license = lib.licenses.agpl3Only;
       maintainers = with lib.maintainers; [ nickcao _0x4A6F teutat3s raitobezarius ];
-      knownVulnerabilities = (lib.optional eol "Garage version ${version} is EOL");
+      knownVulnerabilities = lib.optional eol "Garage version ${version} is EOL";
       inherit broken;
     };
   };
