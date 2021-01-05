From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Tue, 05 Jan 2021 13:56:13 +0000
Message-ID: <92708.rc551946260@nixpkgs.nixlore.dev>
In-Reply-To: <92708.patch.2cc1925c040c@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev> <92708.patch.2cc1925c040c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#discussion_r551946260
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libjpeg-turbo/default.nix b/pkgs/development/libraries/libjpeg-turbo/default.nix
> @@ -15,11 +15,17 @@ stdenv.mkDerivation rec {
> [...]
> +  patches = [ ./0001-Compile-transupp.c-as-part-of-the-library.patch ]
> +    ++ stdenv.lib.optional (stdenv.hostPlatform.libc or null == "msvcrt")
>        ./mingw-boolean.patch;
>  
> -  outputs = [ "bin" "dev" "out" "man" "doc" ];
> +  postFixup = ''
> +    mkdir -p $dev_internal/include
> +    mv $dev/include/transupp.h -t $dev_internal/include

```suggestion
    moveToOutput include/transupp.h $dev_private
```
And remove mkdir.

This is `outputs=[];`-friendly.
