From: "maisem" <maisem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nsis: enable builds on darwin.
Date: Wed, 28 Apr 2021 21:48:33 +0000
Message-ID: <120903.c828802372@nixpkgs.nixlore.dev>
In-Reply-To: <120903@nixpkgs.nixlore.dev>
References: <120903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120903#issuecomment-828802372
X-GitHub-Login: maisem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here is a fix:
> 
> ```diff
> diff --git a/pkgs/development/tools/nsis/default.nix b/pkgs/development/tools/nsis/default.nix
> index 828bd43f847..052dc5bbd00 100644
> --- a/pkgs/development/tools/nsis/default.nix
> +++ b/pkgs/development/tools/nsis/default.nix
> @@ -33,23 +33,32 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ sconsPackages.scons_3_1_2 ];
>    buildInputs = [ zlib ] ++ lib.optionals stdenv.isDarwin [ libiconv ];
>  
> -  nsisIncludes = symlinkJoin {
> -    name = "includes";
> +  CPPPATH = symlinkJoin {
> +    name = "nsis-includes";
>      paths = [ zlib.dev ] ++ lib.optionals stdenv.isDarwin [ libiconv ];
>    };
>  
> +  LIBPATH = symlinkJoin {
> +    name = "nsis-libs";
> +    paths = [ zlib ] ++ lib.optionals stdenv.isDarwin [ libiconv ];
> +  };
> +
>    sconsFlags = [
>      "SKIPSTUBS=all"
>      "SKIPPLUGINS=all"
>      "SKIPUTILS=all"
>      "SKIPMISC=all"
> -    "APPEND_CPPPATH=${nsisIncludes}/include"
> -    "APPEND_LIBPATH=${zlib}/lib"
>      "NSIS_CONFIG_CONST_DATA=no"
> -  ];
> +  ] ++ lib.optional stdenv.isDarwin "APPEND_LINKFLAGS=-liconv";
>  
> -  preBuild = lib.optionalString stdenv.isLinux ''
> -    sconsFlagsArray+=("PATH=$PATH")
> +  preBuild = ''
> +    sconsFlagsArray+=(
> +      "PATH=$PATH"
> +      "CC=$CC"
> +      "CXX=$CXX"
> +      "APPEND_CPPPATH=$CPPPATH/include"
> +      "APPEND_LIBPATH=$LIBPATH/lib"
> +    )
>    '';
>  
>    prefixKey = "PREFIX=";
> ```

this worked! Thank you!
