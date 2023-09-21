From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] dotnet: get dwarfdump from ld64
Date: Thu, 21 Sep 2023 22:34:17 +0000
Message-ID: <256590.patch.89f325cae81b@nixpkgs.nixlore.dev>
In-Reply-To: <256590@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590/commits/89f325cae81b2f95953982febd976d5d8a4898c1
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/vmr.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
index 3638da1117e9..0b7931cb411d 100644
--- a/pkgs/development/compilers/dotnet/vmr.nix
+++ b/pkgs/development/compilers/dotnet/vmr.nix
@@ -17,6 +17,7 @@
 , glibcLocales
 , ensureNewerSourcesForZipFilesHook
 , darwin
+, ld64
 , xcbuild
 , swiftPackages
 , openssl
@@ -42,7 +43,6 @@ let
     isDarwin
     buildPlatform
     targetPlatform;
-  inherit (darwin) cctools;
   inherit (swiftPackages) apple_sdk swift;
 
   releaseManifest = lib.importJSON releaseManifestFile;
@@ -54,13 +54,13 @@ let
 
   sigtool = callPackage ./sigtool.nix {};
 
-  # we need dwarfdump from cctools, but can't have e.g. 'ar' overriding stdenv
+  # we need dwarfdump from ld64
   dwarfdump = stdenvNoCC.mkDerivation {
     name = "dwarfdump-wrapper";
     dontUnpack = true;
     installPhase = ''
       mkdir -p "$out/bin"
-      ln -s "${cctools}/bin/dwarfdump" "$out/bin"
+      ln -s "${ld64}/bin/dwarfdump" "$out/bin"
     '';
   };
 
