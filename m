From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetype: makeWrapper doesn't cross compile to windows
Date: Thu, 27 Jul 2023 16:49:55 +0000
Message-ID: <245615.rc1276563741@nixpkgs.nixlore.dev>
In-Reply-To: <245615.patch.93f79d3d95fc@nixpkgs.nixlore.dev>
References: <245615@nixpkgs.nixlore.dev> <245615.patch.93f79d3d95fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245615#discussion_r1276563741
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freetype/default.nix b/pkgs/development/libraries/freetype/default.nix
> @@ -38,7 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
>    propagatedBuildInputs = [ zlib bzip2 brotli libpng ]; # needed when linking against freetype
>  
>    # dependence on harfbuzz is looser than the reverse dependence
> -  nativeBuildInputs = [ pkg-config which makeWrapper ]
> +  nativeBuildInputs = [ pkg-config which ]
> +    ++ lib.optional (!stdenv.hostPlatform.isWindows) makeWrapper

Should this be `stdenv.hostPlatform.isMinGW`? I think makeWrapper is a valid input when targeting cygwin.
