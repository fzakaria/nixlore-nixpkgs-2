From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portaudio: 190600-20161030 -> 190700_20210406
Date: Sat, 24 Jul 2021 22:33:40 +0000
Message-ID: <129928.rc676052353@nixpkgs.nixlore.dev>
In-Reply-To: <129928.patch.9d1ef5706ad5@nixpkgs.nixlore.dev>
References: <129928@nixpkgs.nixlore.dev> <129928.patch.9d1ef5706ad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129928#discussion_r676052353
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/portaudio/default.nix b/pkgs/development/libraries/portaudio/default.nix
> @@ -1,32 +1,32 @@
> [...]
> -  buildInputs = [ libjack2 ]
> -    ++ lib.optional (!stdenv.isDarwin) alsa-lib;
> +  buildInputs = lib.optional (!stdenv.isDarwin) alsa-lib;
>  
>    configureFlags = [ "--disable-mac-universal" "--enable-cxx" ];
>  
> -  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=nullability-inferred-on-nested-type -Wno-error=nullability-completeness-on-arrays";
> +  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=implicit-const-int-float-conversion -Wno-error=nullability-completeness-on-arrays";

I got on Mac:
```
  error: unknown warning option '-Werror=implicit-const-int-float-conversion'; did you mean '-Werror=bitfield-constant-conversion'? [-Werror,-Wunknown-warning-option]
  make: *** [Makefile:228: src/common/pa_allocation.lo] Error 1
```
