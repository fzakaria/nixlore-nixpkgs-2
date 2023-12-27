From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lesspipe: validate and add script dependencies
Date: Wed, 27 Dec 2023 00:56:41 +0000
Message-ID: <254409.rc1436673760@nixpkgs.nixlore.dev>
In-Reply-To: <254409.rc1436633920@nixpkgs.nixlore.dev>
References: <254409@nixpkgs.nixlore.dev> <254409.rc1436633920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254409#discussion_r1436673760
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lesspipe/default.nix b/pkgs/tools/misc/lesspipe/default.nix
> @@ -28,9 +47,62 @@ stdenv.mkDerivation rec {
> [...]
> +        gnugrep
> +        gnused
> +        gnutar
> +        iconv
> +        procps
> +        ncurses
> +        locale
> +      ];

https://github.com/wofr06/lesspipe/blob/lesspipe/lesspipe.sh#L799 is the usage site. Do you have lesspipe disabled on your system? I can't see how it would work without replacement on a system that doesn't have `locale`.
