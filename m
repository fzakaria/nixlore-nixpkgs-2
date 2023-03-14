From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rbdoom-3-bfg: init at 1.4.0
Date: Tue, 14 Mar 2023 11:06:16 +0000
Message-ID: <215937.rc1135374876@nixpkgs.nixlore.dev>
In-Reply-To: <215937.rc1134749869@nixpkgs.nixlore.dev>
References: <215937@nixpkgs.nixlore.dev> <215937.rc1134749869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215937#discussion_r1135374876
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rbdoom-3-bfg/default.nix b/pkgs/games/rbdoom-3-bfg/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    zlib
> +  ];
> +
> +  cmakeDir = "../neo";
> +  cmakeFlags = [
> +    "-DFFMPEG=OFF"
> +    "-DBINKDEC=ON"
> +    "-DUSE_SYSTEM_ZLIB=ON"

Do you think you could add something like this to pull the commit from master branch that fixes it?

This diff builds for me

```diff
diff --git a/pkgs/games/rbdoom-3-bfg/default.nix b/pkgs/games/rbdoom-3-bfg/default.nix
index d2c91a0395f..375fec174e4 100644
--- a/pkgs/games/rbdoom-3-bfg/default.nix
+++ b/pkgs/games/rbdoom-3-bfg/default.nix
@@ -1,10 +1,12 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , cmake
 , directx-shader-compiler
 , libGLU
 , libpng
+, libjpeg
 , openal
 , rapidjson
 , SDL2
@@ -25,6 +27,14 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
+  patches = [
+    (fetchpatch {
+      name = "remove-jpeg_internals-define.patch";
+      url = "https://github.com/RobertBeckebans/RBDOOM-3-BFG/commit/de6ab9d31ffcd6eba26df69f8c77da38a0ab4722.diff";
+      hash = "sha256-3XbWmQtY/8a90IqDtN5TNT5EOa+i5mFOH+H9tuZqTmU=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     directx-shader-compiler
@@ -33,6 +43,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libGLU
     libpng
+    libjpeg
     openal
     rapidjson
     SDL2
@@ -47,6 +58,7 @@ stdenv.mkDerivation rec {
     "-DBINKDEC=ON"
     "-DUSE_SYSTEM_LIBGLEW=ON"
     "-DUSE_SYSTEM_LIBPNG=ON"
+    "-DUSE_SYSTEM_LIBJPEG=ON"
     "-DUSE_SYSTEM_RAPIDJSON=ON"
     "-DUSE_SYSTEM_ZLIB=ON"
   ];
```
