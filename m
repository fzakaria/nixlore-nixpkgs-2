From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Xonotic fix 2
Date: Sat, 19 Dec 2020 17:02:40 +0000
Message-ID: <90282.rc546259881@nixpkgs.nixlore.dev>
In-Reply-To: <90282.patch.fac167cf3019@nixpkgs.nixlore.dev>
References: <90282@nixpkgs.nixlore.dev> <90282.patch.fac167cf3019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90282#discussion_r546259881
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xonotic/default.nix b/pkgs/games/xonotic/default.nix
> @@ -141,18 +163,15 @@ in rec {
>    } (''
>      mkdir -p $out/bin
>    '' + lib.optionalString withDedicated ''
> -    ln -s ${xonotic-unwrapped}/bin/xonotic-dedicated $out/bin/
> +    ln -s ${xonotic-unwrapped}/bin/xonotic-dedicated $out/bin/xonotic-dedicated

This is a no-op, can you explain the motivation?
