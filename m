From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] garage: mark 0.8 broken on Darwin
Date: Sat, 15 Oct 2022 20:43:02 +0000
Message-ID: <196195.patch.5d68e8482f84@nixpkgs.nixlore.dev>
In-Reply-To: <196195@nixpkgs.nixlore.dev>
References: <196195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196195/commits/5d68e8482f840f0760c5408a3d3c4fac83dabf32
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/garage/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index 8b6efd7f112b..18c2b96de807 100644
--- a/pkgs/tools/filesystems/garage/default.nix
+++ b/pkgs/tools/filesystems/garage/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, rustPlatform, fetchFromGitea, openssl, pkg-config, protobuf
 , testers, Security, garage, nixosTests }:
 let
-  generic = { version, sha256, cargoSha256, eol ? false }: rustPlatform.buildRustPackage {
+  generic = { version, sha256, cargoSha256, eol ? false, broken ? false }: rustPlatform.buildRustPackage {
     pname = "garage";
     inherit version;
 
@@ -62,6 +62,7 @@ let
       license = lib.licenses.agpl3Only;
       maintainers = with lib.maintainers; [ nickcao _0x4A6F teutat3s raitobezarius ];
       knownVulnerabilities = (lib.optional eol "Garage version ${version} is EOL");
+      inherit broken;
     };
   };
 in
@@ -83,6 +84,8 @@ in
       version = "0.8.0";
       sha256 = "sha256-c2RhHfg0+YV2E9Ckl1YSc+0nfzbHPIt0JgtT0DND9lA=";
       cargoSha256 = "sha256-vITXckNOiJbMuQW6/8p7dsZThkjxg/zUy3AZBbn33no=";
+      # On Darwin, tests are failing.
+      broken = stdenv.isDarwin;
     };
 
     garage_0_8 = garage_0_8_0;
