From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openalSoft: support cross-compilation
Date: Sat, 01 Jan 2022 23:22:18 +0000
Message-ID: <151815.rc777147290@nixpkgs.nixlore.dev>
In-Reply-To: <151815.patch.1674e25fb15f@nixpkgs.nixlore.dev>
References: <151815@nixpkgs.nixlore.dev> <151815.patch.1674e25fb15f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151815#discussion_r777147290
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openal-soft/default.nix b/pkgs/development/libraries/openal-soft/default.nix
> @@ -2,6 +2,7 @@
>  , alsaSupport ? !stdenv.isDarwin, alsa-lib
>  , pulseSupport ? !stdenv.isDarwin, libpulseaudio
>  , CoreServices, AudioUnit, AudioToolbox
> +, glibc

this will fail on musl-based platforms.
Suggestion:
```diff
diff --git a/pkgs/development/libraries/openal-soft/default.nix b/pkgs/development/libraries/openal-soft/default.nix
index 6e1026529bd..d2cdebdf355 100644
--- a/pkgs/development/libraries/openal-soft/default.nix
+++ b/pkgs/development/libraries/openal-soft/default.nix
@@ -2,7 +2,6 @@
 , alsaSupport ? !stdenv.isDarwin, alsa-lib
 , pulseSupport ? !stdenv.isDarwin, libpulseaudio
 , CoreServices, AudioUnit, AudioToolbox
-, glibc
 }:
 
 stdenv.mkDerivation rec {
@@ -28,7 +27,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) glibc
+  buildInputs = lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) stdenv.cc.libc
     ++ lib.optional alsaSupport alsa-lib
     ++ lib.optional pulseSupport libpulseaudio
     ++ lib.optionals stdenv.isDarwin [ CoreServices AudioUnit AudioToolbox ];
```
