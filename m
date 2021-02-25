From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-c-common: fix build on clang 11
Date: Thu, 25 Feb 2021 07:33:50 +0000
Message-ID: <114319.rc582602461@nixpkgs.nixlore.dev>
In-Reply-To: <114319.rc582593176@nixpkgs.nixlore.dev>
References: <114319@nixpkgs.nixlore.dev> <114319.rc582593176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114319#discussion_r582602461
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aws-c-common/default.nix b/pkgs/development/libraries/aws-c-common/default.nix
> @@ -20,6 +20,12 @@ stdenv.mkDerivation rec {
>    NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin
>      "-Wno-nullability-extension -Wno-typedef-redefinition";
>  
> +  preConfigure = ''
> +    # Remove once https://github.com/awslabs/aws-c-common/pull/764 is merged
> +    substituteInPlace source/posix/system_info.c \
> +      --replace 'const char *s_get_executable_path()' 'const static char *s_get_executable_path()'
> +  '';

Amended.
