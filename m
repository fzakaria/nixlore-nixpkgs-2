From: "Jonathan Rudenberg" <jonathan@titanous.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makemkv: add libcurl to runtimeDependencies
Date: Sat, 20 Nov 2021 18:11:59 +0000
Message-ID: <146780.patch.717bac8a4d88@nixpkgs.nixlore.dev>
In-Reply-To: <146780@nixpkgs.nixlore.dev>
References: <146780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146780/commits/717bac8a4d88852d8a71e5ea91fc13064da9c0a0
X-GitHub-Login: titanous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows MakeMKV to download some files at runtime that are necessary
for reading certain discs.
---
 pkgs/applications/video/makemkv/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/video/makemkv/default.nix b/pkgs/applications/video/makemkv/default.nix
index 122274930367..26d80b1596c2 100644
--- a/pkgs/applications/video/makemkv/default.nix
+++ b/pkgs/applications/video/makemkv/default.nix
@@ -3,6 +3,7 @@
 , fetchurl
 , autoPatchelfHook
 , pkg-config
+, curl
 , ffmpeg
 , openssl
 , qtbase
@@ -42,6 +43,8 @@ in mkDerivation {
 
   buildInputs = [ ffmpeg openssl qtbase zlib ];
 
+  runtimeDependencies = [ (lib.getLib curl) ];
+
   qtWrapperArgs =
     let
       binPath = lib.makeBinPath [ jre_headless ];
