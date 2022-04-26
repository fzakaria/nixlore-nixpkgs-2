From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] Fixed function as string error
Date: Tue, 26 Apr 2022 16:27:55 +0000
Message-ID: <170443.patch.4cb4cd938562@nixpkgs.nixlore.dev>
In-Reply-To: <170443@nixpkgs.nixlore.dev>
References: <170443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170443/commits/4cb4cd938562fba0361494da3f9beb44db703e0d
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ue5/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/ue5/default.nix b/pkgs/games/ue5/default.nix
index 8219b3cb900a..3286ec172b65 100644
--- a/pkgs/games/ue5/default.nix
+++ b/pkgs/games/ue5/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, unzip, fetchurl, requireFile, dotnet-sdk_3, lib, writeScript, dotnetPackages, linkFarmFromDrvs, ... }:
+{ callPackage, stdenv, unzip, fetchurl, requireFile, dotnet-sdk_3, lib, writeScript, dotnetPackages, linkFarmFromDrvs, ... }:
 
 
 if !lib.versionAtLeast dotnet-sdk_3.version "3.1" then
@@ -6,7 +6,7 @@ if !lib.versionAtLeast dotnet-sdk_3.version "3.1" then
 else
 
 let
-  fhsenv = import ./fhsenv.nix;
+  fhsenv = callPackage ./fhsenv.nix {};
 
   deps = import ./cdn-deps.nix { inherit fetchurl; };
   linkDeps = writeScript "link-deps.sh" (lib.concatMapStringsSep "\n" (hash:
