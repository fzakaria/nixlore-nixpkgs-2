From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lensfun: fix build on x86_64-darwin
Date: Fri, 13 Jan 2023 14:15:55 +0000
Message-ID: <210536.rc1069511601@nixpkgs.nixlore.dev>
In-Reply-To: <210536.patch.5a6019fc8312@nixpkgs.nixlore.dev>
References: <210536@nixpkgs.nixlore.dev> <210536.patch.5a6019fc8312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210536#discussion_r1069511601
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lensfun/default.nix b/pkgs/development/libraries/lensfun/default.nix
> @@ -45,6 +45,10 @@ stdenv.mkDerivation {
>  
>    cmakeFlags = [ "-DINSTALL_HELPER_SCRIPTS=OFF" ];
>  
> +  # error: invalid suffix on literal; C++11 requires a space between literal and identifier
> +  NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.isDarwin && stdenv.isx86_64)

Hmmh, is this really an arch-specific build failure, or is the fact we're using another compiler version on that platform leaking through?

Wonder if we could address the warnings, apply a patch unconditionally and send it upstream.
