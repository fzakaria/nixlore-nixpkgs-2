From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btdu: init at 0.3.1
Date: Thu, 03 Feb 2022 20:14:40 +0000
Message-ID: <157197.rc798932997@nixpkgs.nixlore.dev>
In-Reply-To: <157197.rc798009940@nixpkgs.nixlore.dev>
References: <157197@nixpkgs.nixlore.dev> <157197.rc798009940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157197#discussion_r798932997
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/btdu/default.nix b/pkgs/tools/misc/btdu/default.nix
> @@ -40,7 +40,8 @@ stdenv.mkDerivation rec {
>      '';
>  
>  
> -    nativeBuildInputs = [ ldc dub gdc dtools dmd ncurses ];
> +    nativeBuildInputs = [ dub gdc dmd ];

this builds for me
```diff
diff --git a/pkgs/tools/misc/btdu/default.nix b/pkgs/tools/misc/btdu/default.nix
index c983fd13216..fb0d5090ad5 100644
--- a/pkgs/tools/misc/btdu/default.nix
+++ b/pkgs/tools/misc/btdu/default.nix
@@ -1,4 +1,4 @@
-{stdenv, lib, fetchurl, dub, ncurses, dmd, gdc }:
+{stdenv, lib, fetchurl, dub, ncurses, ldc, zlib }:
 
 let
     _d_ae_ver              = "0.0.3100";
@@ -40,8 +40,8 @@ stdenv.mkDerivation rec {
     '';
 
 
-    nativeBuildInputs = [ dub gdc dmd ];
-    buildInputs = [ ncurses ];
+    nativeBuildInputs = [ dub ldc ];
+    buildInputs = [ ncurses zlib ];
 
     configurePhase = ''
       mkdir home
```
