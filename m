From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Sun, 14 May 2023 13:12:08 +0000
Message-ID: <186484.rc1193145194@nixpkgs.nixlore.dev>
In-Reply-To: <186484.patch.a4f796610fce@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev> <186484.patch.a4f796610fce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#discussion_r1193145194
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -229,6 +229,14 @@ let
> [...]
>      ]
> +    ++ lib.optionals (targetPlatform.libc == "serenity") [
> +      "--enable-initfini-array"
> +      "--enable-threads=posix"
> +      "--with-linker-hash-style=gnu"
> +      "--disable-nls"
> +      # provided by libc
> +      "--disable-libssp"

Maybe this could be merged into the NetBSD case above? Unsure whether that would be better.
