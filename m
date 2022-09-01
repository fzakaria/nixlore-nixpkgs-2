From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_wibo:_0.2.0_=E2=86=92_0.2.4?=
Date: Thu, 01 Sep 2022 03:38:26 +0000
Message-ID: <188797.rc960190032@nixpkgs.nixlore.dev>
In-Reply-To: <188797.rc957612620@nixpkgs.nixlore.dev>
References: <188797@nixpkgs.nixlore.dev> <188797.rc957612620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188797#discussion_r960190032
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wibo/default.nix b/pkgs/applications/emulators/wibo/default.nix
> @@ -1,24 +1,40 @@
> [...]
> +    unzip
>    ];
>  
> +  doCheck = true;
> +  # Test step from https://github.com/decompals/wibo/blob/main/.github/workflows/ci.yml
> +  checkPhase = let
> +    gc = fetchurl {
> +      url = "https://cdn.discordapp.com/attachments/727918646525165659/917185027656286218/GC_WII_COMPILERS.zip";

Oh, and I think you'll need a couple more changes for this to evaluate now, because srcOnly doesn't like using a .zip file with fetchurl. This works for me:

```diff
 { lib
 , stdenv
 , fetchFromGitHub
-, fetchurl
+, fetchzip
 , srcOnly
 , cmake
 , unzip
@@ -28,15 +28,15 @@ stdenv.mkDerivation rec {
   checkPhase = let
     gc = srcOnly {
       name = "GC_WII_COMPILERS";
-      src = fetchurl {
+      src = fetchzip {
         url = "https://cdn.discordapp.com/attachments/727918646525165659/917185027656286218/GC_WII_COMPILERS.zip";
-        hash = "sha256-iT5i/PUe37aEB9zoW0k+ic9ZDnkWn6Us6IOHtsjI9qc=";
+        hash = "sha256-o+UrmIbCsa74LxtLofT0DKrTRgT0qDK5/V7GsG2Zprc=";
+        stripRoot = false;
       };
       meta.license = lib.licenses.unfree;
     };
   in lib.optionalString doCheck ''
-    unzip ${gc}
-    MWCIncludes=. ./wibo GC/2.7/mwcceppc.exe -c ../test/test.c
+    MWCIncludes=. ./wibo ${gc}/GC/2.7/mwcceppc.exe -c ../test/test.c
     file test.o | grep "ELF 32-bit"
   '';
 
```
