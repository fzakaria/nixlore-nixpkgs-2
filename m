From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: strip kernel to avoid reference cycles
Date: Sat, 29 Apr 2023 09:08:41 +0000
Message-ID: <228018.rc1181024259@nixpkgs.nixlore.dev>
In-Reply-To: <228018.patch.2458c94c9e17@nixpkgs.nixlore.dev>
References: <228018@nixpkgs.nixlore.dev> <228018.patch.2458c94c9e17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228018#discussion_r1181024259
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -376,6 +379,10 @@ stdenv.mkDerivation ({
>    preFixup = ''
>      # Don't strip $dev/lib/modules/*/vmlinux
>      stripDebugList="$(cd $dev && echo lib/modules/*/build/*/)"
> +  '' + lib.optionalString (stdenv.hostPlatform.isPower64) ''
> +    $STRIP -s $out/zImage || true
> +  '' + lib.optionalString (stdenv.hostPlatform.isMips) ''
> +    $STRIP -s $out/vmlinux || true

This is what I was trying to avoid — I'd rather have the stripping done by the kernel build system where it supports it, because they'll do a better job of setting the right flags, I think.

On MIPS, there's the `vmlinux.bin` target, which is stripped.  Does that work?
