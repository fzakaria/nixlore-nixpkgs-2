From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] glibc: 2.33-108 -> 2.34-115
Date: Sun, 27 Feb 2022 13:07:53 +0000
Message-ID: <133431.rc815437176@nixpkgs.nixlore.dev>
In-Reply-To: <133431.rc783029210@nixpkgs.nixlore.dev>
References: <133431@nixpkgs.nixlore.dev> <133431.rc783029210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431#discussion_r815437176
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -131,6 +131,26 @@ let
> [...]
> +      # because `kmod` isn't linked against `libpthread.so.0` anymore (since
> +      # it was merged into `libc.so.6` since version `2.34`), but still needs
> +      # to access it for some reason. This is not an issue in stage-1 itself
> +      # because of the  `LD_LIBRARY_PATH`-variable and anytime later because the rpath of
> +      # kmod/modprobe points to glibc's `$out/lib` where `libpthread.so.6` exists.
> +      # However, this is a problem when the kernel calls `modprobe` inside
> +      # the initial ramdisk because it doesn't know about the
> +      # `LD_LIbRARY_PATH` and the rpath was nuked.

Done. Commit will be part of the next push.
