From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lesspipe: validate and add script dependencies
Date: Wed, 27 Dec 2023 01:30:04 +0000
Message-ID: <254409.rc1436682162@nixpkgs.nixlore.dev>
In-Reply-To: <254409.rc1436633920@nixpkgs.nixlore.dev>
References: <254409@nixpkgs.nixlore.dev> <254409.rc1436633920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254409#discussion_r1436682162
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

Curious:
```bash
$ bash

$ a=$(false) || a=utf-8

$ echo $? && echo $a
0
utf-8

$ a=$(commandnotfound) || a=utf-8
commandnotfound: command not found

$ echo $? && echo $a
0
utf-8

$ a=$(echo) || a=utf-8

$ echo $? && echo $a
0


```
