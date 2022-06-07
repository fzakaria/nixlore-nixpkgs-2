From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dxvk: refactor derivation and Darwin support
Date: Tue, 07 Jun 2022 13:55:56 +0000
Message-ID: <175851.rc891263851@nixpkgs.nixlore.dev>
In-Reply-To: <175851.rc891203112@nixpkgs.nixlore.dev>
References: <175851@nixpkgs.nixlore.dev> <175851.rc891203112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175851#discussion_r891263851
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/dxvk/default.nix b/pkgs/misc/dxvk/default.nix
> @@ -70,32 +72,17 @@ let
> [...]
>      meta = {
>        description = "A Vulkan-based translation layer for Direct3D 9/10/11";
>        homepage = "https://github.com/doitsujin/dxvk";
>        changelog = "https://github.com/doitsujin/dxvk/releases";
>        maintainers = [ lib.maintainers.reckenrode ];
>        license = lib.licenses.zlib;
> -      platforms = lib.platforms.unix;
> +      platforms = [ "x86_64-darwin" "i686-freebsd" "x86_64-freebsd" "i686-linux" "x86_64-linux" ];

I’ll remove FreeBSD. I was trying to keep things comprehensive since platforms was set to `unix` previously.
