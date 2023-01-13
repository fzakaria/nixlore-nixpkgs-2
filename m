From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lensfun: fix build on x86_64-darwin
Date: Fri, 13 Jan 2023 14:22:32 +0000
Message-ID: <210536.rc1069519044@nixpkgs.nixlore.dev>
In-Reply-To: <210536.rc1069511601@nixpkgs.nixlore.dev>
References: <210536@nixpkgs.nixlore.dev> <210536.rc1069511601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210536#discussion_r1069519044
X-GitHub-Login: wegank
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

Oh, it was fixed upstream at lensfun/lensfun#1957. Using fetchpatch now.
