From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5_4: add readline support
Date: Thu, 31 Dec 2020 09:53:35 +0000
Message-ID: <107885.rc550444541@nixpkgs.nixlore.dev>
In-Reply-To: <107885.r560310805@nixpkgs.nixlore.dev>
References: <107885@nixpkgs.nixlore.dev> <107885.r560310805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107885#discussion_r550444541
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/default.nix b/pkgs/development/interpreters/lua-5/default.nix
> @@ -22,6 +22,7 @@ in rec {
>        # https://github.com/archlinux/svntogit-packages/tree/packages/lua/trunk
>        ./liblua.so.patch
>      ];
> +    postConfigure = ''makeFlagsArray+=(CFLAGS+="-DLUA_USE_READLINE=1" LDFLAGS=-lreadline)'';

I see there's logic to add readline in `src/Makefile` by using `PLAT=linux-readline` instead of `PLAT=linux`. I wonder if it'd be possible to replace that for lua 5.4?
