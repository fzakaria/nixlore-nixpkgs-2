From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-cli: init 20200106
Date: Mon, 26 Jul 2021 19:18:20 +0000
Message-ID: <131275.rc676877431@nixpkgs.nixlore.dev>
In-Reply-To: <131275.rc676027783@nixpkgs.nixlore.dev>
References: <131275@nixpkgs.nixlore.dev> <131275.rc676027783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131275#discussion_r676877431
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-cli/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-cli/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "telegram-cli";
> +  version = "20200106";
> +
> +  src = fetchFromGitHub {
> +    owner = "kenorb-contrib";
> +    repo = "tg";
> +    rev = "e63c9ddcf391de7f131c5d0849713b2fe14fef11";

If I do that, it errors as:

> $ nix build .#telegram-cli
> error: builder for '/nix/store/qb34a2r560cgrnz3zhdbk6ibnlv59ki5-source.drv' failed with exit code 1;
>        last 10 log lines:
>        > remote: Enumerating objects: 87, done.
>        > remote: Counting objects: 100% (87/87), done.
>        > remote: Compressing objects: 100% (72/72), done.
>        > remote: Total 87 (delta 5), reused 39 (delta 3), pack-reused 0
>        > Unpacking objects: 100% (87/87), 180.65 KiB | 635.00 KiB/s, done.
>        > From https://github.com/kenorb-contrib/tg
>        >  * tag               20200106   -> FETCH_HEAD
>        > fatal: Not a valid object name 20200106
>        > Unrecognized git object type:
>        > Unable to checkout 20200106 from https://github.com/kenorb-contrib/tg.git.
>        For full logs, run 'nix log /nix/store/qb34a2r560cgrnz3zhdbk6ibnlv59ki5-source.drv'.
> error: 1 dependencies of derivation '/nix/store/4lbhjglrdy7wdr866jh56r8pvh3lbn02-telegram-cli-20200106.drv' failed to build

Any idea?
