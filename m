From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glm: fix eval
Date: Thu, 23 Feb 2023 17:43:33 +0000
Message-ID: <217879.rc1116040013@nixpkgs.nixlore.dev>
In-Reply-To: <217879.patch.7b01e4929f49@nixpkgs.nixlore.dev>
References: <217879@nixpkgs.nixlore.dev> <217879.patch.7b01e4929f49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217879#discussion_r1116040013
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glm/default.nix b/pkgs/development/libraries/glm/default.nix
> @@ -28,10 +28,8 @@ stdenv.mkDerivation rec {
> [...]
>    nativeBuildInputs = [ cmake ];
>  
> -  env.NIX_CFLAGS_COMPILE =
> -    lib.optionals (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "11") [
> -      "-fno-ipa-modref" # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=102823
> -    ];
> +  # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=102823
> +  NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "11") "-fno-ipa-modref";

```suggestion
  env.NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "11") "-fno-ipa-modref";
```
See https://github.com/NixOS/nixpkgs/pull/217206/commits/f9fdf2d4028eac28a074c9ad75d309b3dcbf8e7a.
