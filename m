From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] glibc: 2.33-108 -> 2.34-115
Date: Sun, 27 Feb 2022 13:19:15 +0000
Message-ID: <133431.rc815438661@nixpkgs.nixlore.dev>
In-Reply-To: <133431.rc805338099@nixpkgs.nixlore.dev>
References: <133431@nixpkgs.nixlore.dev> <133431.rc805338099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431#discussion_r815438661
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
> @@ -119,6 +119,16 @@ callPackage ./common.nix { inherit stdenv; } {
> [...]
>        rm -rf $out/var $bin/bin/sln
> +
> +      # Backwards-compatibility to fix e.g.
> +      # "configure: error: Pthreads are required to build libgomp" during `gcc`-build
> +      # because it's not actually needed anymore to link against `pthreads` since
> +      # it's now part of `libc.so.6` itself, but the gcc build breaks if
> +      # this doesn't work.
> +      ln -sf $out/lib/libpthread.so.0 $out/lib/libpthread.so

Done, change will be part of the next push.

However, this doesn't fix the initrd issue on its own: `${pkgs.kmod}` doesn't have `libpthread` in its `DT_NEEDED` and thus doesn't seem to be linked against it anymore. Also, due to no other references, `libpthread.a` isn't part of `$out/lib` from `extra-utils`, so the hack is still needed IMO.
