From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libglvnd: disable asm on aarch64-darwin
Date: Fri, 26 Feb 2021 18:50:19 +0000
Message-ID: <113751.rc583847618@nixpkgs.nixlore.dev>
In-Reply-To: <113751.rc579669834@nixpkgs.nixlore.dev>
References: <113751@nixpkgs.nixlore.dev> <113751.rc579669834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113751#discussion_r583847618
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libglvnd/default.nix b/pkgs/development/libraries/libglvnd/default.nix
> @@ -31,8 +31,11 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  # Indirectly: https://bugs.freedesktop.org/show_bug.cgi?id=35268
> -  configureFlags  = lib.optional stdenv.hostPlatform.isMusl "--disable-tls";
> +  configureFlags  = []
> +    # Indirectly: https://bugs.freedesktop.org/show_bug.cgi?id=35268
> +    ++ lib.optional stdenv.hostPlatform.isMusl "--disable-tls"
> +    # Remove when aarch64-darwin asm support is upstream
> +    ++ lib.optional (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) "--disable-asm";

Thanks! LGTM then :)

> This is a compile time error, not a run time one.

Interesting, that might actually be an issue with `Apple clang` then (from https://gitlab.freedesktop.org/glvnd/libglvnd/-/issues/216 it looks like the compiler cannot (properly) handle inline assembly but the output could be misleading).

Edit: Nvm (I didn't know what mach-o is):
> so it tries to use assembly that is not supported by mach-o
