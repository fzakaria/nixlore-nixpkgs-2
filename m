From: "AtnNn" <AtnNn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 7zz: cross-compile for mingw
Date: Tue, 21 Feb 2023 12:21:11 +0000
Message-ID: <217472.rc1112979165@nixpkgs.nixlore.dev>
In-Reply-To: <217472.rc1112759644@nixpkgs.nixlore.dev>
References: <217472@nixpkgs.nixlore.dev> <217472.rc1112759644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217472#discussion_r1112979165
X-GitHub-Login: AtnNn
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

The case of these headers and libraries isn't wrong, it's just meant for a case-insensitive filesystem. Microsoft's documentation itself uses inconsistent casing. The ability to use camel case to make header names more readable could be considered a feature!

I've sent the patch upstream https://sourceforge.net/p/sevenzip/patches/406/
