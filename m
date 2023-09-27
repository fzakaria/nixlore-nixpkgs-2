From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: Add pkg test for rendering
Date: Wed, 27 Sep 2023 00:54:22 +0000
Message-ID: <245613.rc1337913838@nixpkgs.nixlore.dev>
In-Reply-To: <245613.rc1336331964@nixpkgs.nixlore.dev>
References: <245613@nixpkgs.nixlore.dev> <245613.rc1336331964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245613#discussion_r1337913838
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -15,6 +15,9 @@
>  , potrace
>  , openxr-loader
>  , embree, gmp, libharu
> +, blender

Does not appear to work. As far as I can tell, that is the attrset, not the derivation itself (I guess that makes sense given I see it usually as `finalAttrs`). Perhaps I’m missing something, though.

Given

```diff 
diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
index 5a55973a3a20..b515298bb55f 100644
--- a/pkgs/applications/misc/blender/default.nix
+++ b/pkgs/applications/misc/blender/default.nix
@@ -17,7 +17,6 @@
 , embree, gmp, libharu
 , mesa
 , runCommand
-, blender
 }:
 
 let
@@ -29,7 +28,7 @@ let
   };
 
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (self: rec {
   pname = "blender";
   version = "3.6.2";
 
@@ -213,7 +212,7 @@ stdenv.mkDerivation rec {
         for engine in BLENDER_EEVEE CYCLES; do
           echo "Rendering with $engine..."
           # Beware that argument order matters
-          ${blender}/bin/blender \
+          ${self}/bin/blender \
             --background \
             -noaudio \
             --factory-startup \
@@ -239,4 +238,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ goibhniu veprbl ];
     mainProgram = "blender";
   };
-}
+})
```

yields

```
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'blender-test'
         whose name attribute is located at .../nixpkgs/pkgs/stdenv/generic/make-derivation.nix:300:7

       … while evaluating attribute 'buildCommand' of derivation 'blender-test'

         at .../nixpkgs/pkgs/build-support/trivial-builders/default.nix:87:14:

           86|       enableParallelBuilding = true;
           87|       inherit buildCommand name;
             |              ^
           88|       passAsFile = [ "buildCommand" ]

       error: cannot coerce a set to a string
```
