From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libglvnd: disable asm on aarch64-darwin
Date: Fri, 26 Feb 2021 17:06:48 +0000
Message-ID: <113751.rc583786568@nixpkgs.nixlore.dev>
In-Reply-To: <113751.rc579669834@nixpkgs.nixlore.dev>
References: <113751@nixpkgs.nixlore.dev> <113751.rc579669834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113751#discussion_r583786568
X-GitHub-Login: bobrik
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

Added a link to the upstream issue. This is a compile time error, not a run time one.

Let me know if there's anything else blocking this.
