From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libglvnd: disable asm on aarch64-darwin
Date: Fri, 26 Feb 2021 11:20:37 +0000
Message-ID: <113751.rc583569360@nixpkgs.nixlore.dev>
In-Reply-To: <113751.rc579669834@nixpkgs.nixlore.dev>
References: <113751@nixpkgs.nixlore.dev> <113751.rc579669834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113751#discussion_r583569360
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

There doesn't seem to be one yet. From the brief description it sounds like it fails at runtime due to invalid instructions. Could you also provide that error message (e.g. for future reference)?

`libglvnd` has code for AArch64 that should probably work for the Apple M1 SoC as well so this runtime error might be due to an incorrect host CPU detection (https://github.com/NVIDIA/libglvnd/blob/acc654454867c7cdd681cc1f60f858bcd6e5e729/configure.ac#L119).

Anyway, I'd be fine with `--disable-asm` for `aarch64-darwin` but finding a proper solution / contacting upstream (they might not be that "enthusiastic" about Apple stuff but in this case it likely doesn't matter) would of course be best.
