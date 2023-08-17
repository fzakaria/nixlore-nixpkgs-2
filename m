From: =?utf-8?q?Tarc=C3=ADsio_Genaro_Rodrigues?= <tarcisio.genaro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncdu: pie for darwin builds
Date: Thu, 17 Aug 2023 10:22:41 +0000
Message-ID: <249722.patch.0af69c7c52cd@nixpkgs.nixlore.dev>
In-Reply-To: <249722@nixpkgs.nixlore.dev>
References: <249722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249722/commits/0af69c7c52cdfe15b917c06bf52e712eeaf247d9
X-GitHub-Login: tarc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix broken darwin compilation. The issue started after the 2.2.2 ->
2.3 update (0b6d39590921).

`ncdu` defaults pie to false while `zig` requires it to be true for
darwin.
---
 pkgs/tools/misc/ncdu/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/misc/ncdu/default.nix b/pkgs/tools/misc/ncdu/default.nix
index 2f8f938051bf..264753464500 100644
--- a/pkgs/tools/misc/ncdu/default.nix
+++ b/pkgs/tools/misc/ncdu/default.nix
@@ -4,6 +4,7 @@
 , ncurses
 , zig_0_11
 , installShellFiles
+, pie ? stdenv.isDarwin
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -24,6 +25,8 @@ stdenv.mkDerivation (finalAttrs: {
     ncurses
   ];
 
+  zigBuildFlags = lib.optional pie "-Dpie=true";
+
   postInstall = ''
     installManPage ncdu.1
   '';
