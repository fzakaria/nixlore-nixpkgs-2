From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdupes: 1.6.1 -> 2.1.1
Date: Mon, 06 Jul 2020 05:32:49 +0000
Message-ID: <92314.rc449991803@nixpkgs.nixlore.dev>
In-Reply-To: <92314.patch.f7c4c5cf98e2@nixpkgs.nixlore.dev>
References: <92314@nixpkgs.nixlore.dev> <92314.patch.f7c4c5cf98e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92314#discussion_r449991803
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fdupes/default.nix b/pkgs/tools/misc/fdupes/default.nix
> @@ -1,17 +1,21 @@
> -{ stdenv, fetchFromGitHub }:
> +{ stdenv, fetchFromGitHub, autoconf, automake, ncurses, pcre2, autoreconfHook }:

```suggestion
{ stdenv, fetchFromGitHub, autoreconfHook, ncurses, pcre2 }:
```

With `autoreconfHook` you can remove `autoconf` and `automake`. I would also order `autoreconfHook` before `ncurses` and `pcre`.
