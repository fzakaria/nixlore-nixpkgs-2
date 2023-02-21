From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 7zz: cross-compile for mingw
Date: Tue, 21 Feb 2023 09:03:20 +0000
Message-ID: <217472.rc1112759644@nixpkgs.nixlore.dev>
In-Reply-To: <217472.patch.045e8b36db28@nixpkgs.nixlore.dev>
References: <217472@nixpkgs.nixlore.dev> <217472.patch.045e8b36db28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217472#discussion_r1112759644
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -56,8 +56,45 @@ stdenv.mkDerivation rec {
>    patches = [ ./fix-build-on-darwin.patch ];
>    patchFlags = [ "-p0" ];
>  
> +  postPatch = lib.optionalString stdenv.hostPlatform.isMinGW ''
> +    find . \( -iname '*.cpp' -o -iname '*.h' -o -iname '*.c' -o -iname '*.rc' \) -print0 \

This is way too brittle. We usually try to apply arch-specific patches unconditionally (see how `fix-build-on-darwin.patch` is applied unconditionally), but this here looks like it's a problem with the mingw environment and path case sensitivity in general, which might be better fixed more globally?
