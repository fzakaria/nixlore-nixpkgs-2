From: "Michael Adler" <therisen06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim-qt: support for custom wrapperArgs
Date: Wed, 06 Jul 2022 07:26:22 +0000
Message-ID: <180321.patch.fce3408ff4f7@nixpkgs.nixlore.dev>
In-Reply-To: <180321@nixpkgs.nixlore.dev>
References: <180321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180321/commits/fce3408ff4f7e6e49fd0c4e3bc8c276014c6deba
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is necessary if you want to add extra Lua packages via nixpkgs.
---
 pkgs/applications/editors/neovim/qt.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/neovim/qt.nix b/pkgs/applications/editors/neovim/qt.nix
index 1da7e7e966e3..6dec73d41d34 100644
--- a/pkgs/applications/editors/neovim/qt.nix
+++ b/pkgs/applications/editors/neovim/qt.nix
@@ -1,7 +1,10 @@
-{ stdenv, makeWrapper, neovim, neovim-qt-unwrapped }:
+{ stdenv, lib, makeWrapper, wrapperArgs ? [], neovim, neovim-qt-unwrapped }:
+
+with lib;
 
 let
   unwrapped = neovim-qt-unwrapped;
+  wrapperArgsStr = if isString wrapperArgs then wrapperArgs else lib.escapeShellArgs wrapperArgs;
 in
 stdenv.mkDerivation {
   pname = "neovim-qt";
@@ -15,7 +18,8 @@ stdenv.mkDerivation {
       --prefix PATH : ${neovim}/bin
   '' else ''
     makeWrapper ${unwrapped}/bin/nvim-qt $out/bin/nvim-qt \
-      --prefix PATH : ${neovim}/bin
+      --prefix PATH : ${neovim}/bin \
+      ${wrapperArgsStr}
 
     # link .desktop file
     mkdir -p $out/share/pixmaps
