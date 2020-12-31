From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5_4: add readline support
Date: Thu, 31 Dec 2020 14:24:15 +0000
Message-ID: <107885.rc550493351@nixpkgs.nixlore.dev>
In-Reply-To: <107885.rc550444541@nixpkgs.nixlore.dev>
References: <107885@nixpkgs.nixlore.dev> <107885.rc550444541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107885#discussion_r550493351
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/default.nix b/pkgs/development/interpreters/lua-5/default.nix
> @@ -22,6 +22,7 @@ in rec {
>        # https://github.com/archlinux/svntogit-packages/tree/packages/lua/trunk
>        ./liblua.so.patch
>      ];
> +    postConfigure = ''makeFlagsArray+=(CFLAGS+="-DLUA_USE_READLINE=1" LDFLAGS=-lreadline)'';

oh , good catch. I have changed that now.
