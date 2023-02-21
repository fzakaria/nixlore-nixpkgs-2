From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 7zz: cross-compile for mingw
Date: Tue, 21 Feb 2023 11:14:15 +0000
Message-ID: <217472.rc1112914992@nixpkgs.nixlore.dev>
In-Reply-To: <217472.rc1112759644@nixpkgs.nixlore.dev>
References: <217472@nixpkgs.nixlore.dev> <217472.rc1112759644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217472#discussion_r1112914992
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

I checked the patch. Indeed all paths seem to be in the windows-only branches.

Could it be that upstream simply got the case wrong, and because they were mostly not cross-compiling, but building on a case-insensitive filesytem it didn't surface so far?
