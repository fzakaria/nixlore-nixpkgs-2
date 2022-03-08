From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pacemaker: init
Date: Tue, 08 Mar 2022 19:30:43 +0000
Message-ID: <162535.rc821999711@nixpkgs.nixlore.dev>
In-Reply-To: <162535.rc821816857@nixpkgs.nixlore.dev>
References: <162535@nixpkgs.nixlore.dev> <162535.rc821816857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162535#discussion_r821999711
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/logging/pacemaker/default.nix b/pkgs/misc/logging/pacemaker/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  NIX_CFLAGS_COMPILE = lib.optionals stdenv.cc.isGNU [
> +    "-Wno-error=strict-prototypes"
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  postInstall = ''
> +    mv $out$out/* $out

This piece is courtesy of @ryantm.

I tried to find alternative ways but couldn't get them to work. I'm leaving it with a comment.
