From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] vscode-extensions: 2021-10-02
Date: Mon, 04 Oct 2021 01:25:27 +0000
Message-ID: <140326.c933073600@nixpkgs.nixlore.dev>
In-Reply-To: <140326@nixpkgs.nixlore.dev>
References: <140326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140326#issuecomment-933073600
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be a nonessential part of the language server. I didn't come across this error due to other commits in my local nixpkgs ... at least the extension hasn't crashed in the times I've been programming things using PyTorch.

```diff
diff --git a/pkgs/misc/vscode-extensions/vscode-utils.nix b/pkgs/misc/vscode-extensions/vscode-utils.nix
index 1de3bce3d0d..70c0ebf4005 100644
--- a/pkgs/misc/vscode-extensions/vscode-utils.nix
+++ b/pkgs/misc/vscode-extensions/vscode-utils.nix
@@ -1,4 +1,5 @@
-{ stdenv, lib, buildEnv, writeShellScriptBin, fetchurl, vscode, unzip, jq }:
+{ stdenv, lib, buildEnv, writeShellScriptBin, fetchurl, vscode, unzip, jq
+, autoPatchelfHook, ncurses, zlib }:
 let
   buildVscodeExtension = a@{
     name,
@@ -11,6 +12,7 @@ let
     dontPatchELF ? true,
     dontStrip ? true,
     buildInputs ? [],
+    nativeBuildInputs ? [],
     ...
   }:
   stdenv.mkDerivation ((removeAttrs a [ "vscodeExtUniqueId" ]) // {
@@ -23,6 +25,8 @@ let
     installPrefix = "share/vscode/extensions/${vscodeExtUniqueId}";

     buildInputs = [ unzip ] ++ buildInputs;
+    nativeBuildInputs = [ autoPatchelfHook stdenv.cc.cc ncurses zlib ] ++ nativeBuildInputs;
+    autoPatchelfIgnoreMissingDeps = true;

     installPhase = ''

```
