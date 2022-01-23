From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php81: 8.1.1 -> 8.1.2
Date: Sun, 23 Jan 2022 12:19:17 +0000
Message-ID: <156179.rc790268608@nixpkgs.nixlore.dev>
In-Reply-To: <156179.patch.6794a2c3f67a@nixpkgs.nixlore.dev>
References: <156179@nixpkgs.nixlore.dev> <156179.patch.6794a2c3f67a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156179#discussion_r790268608
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -540,7 +540,15 @@ lib.makeScope pkgs.newScope (self: with self; {
> [...]
>          }
> -        { name = "sockets"; doCheck = false; }
> +        {
> +          name = "sockets";
> +          doCheck = false;
> +          patches = lib.optional (php.version == "8.1.2")
> +            (fetchpatch {
> +              url = "https://patch-diff.githubusercontent.com/raw/php/php-src/pull/7981.patch";

I would instead point at https://github.com/php/php-src/commit/07aaa34cd418c44f7bc653fafbf49f07fc71b2bf.patch which is the commit that actually made it into their `master`. You may need to use `excludes = [ "NEWS" ];` too as that addition will likely cause a conflict.

Generally we try and avoid pointing at PRs as they can change their contents. Commits that have made it into their `master` are also seen as more "legit" or "the accepted solution" than some PR from some random person.
