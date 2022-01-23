From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php81: 8.1.1 -> 8.1.2
Date: Sun, 23 Jan 2022 12:26:50 +0000
Message-ID: <156179.rc790269454@nixpkgs.nixlore.dev>
In-Reply-To: <156179.rc790268608@nixpkgs.nixlore.dev>
References: <156179@nixpkgs.nixlore.dev> <156179.rc790268608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156179#discussion_r790269454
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

Well, the PR wasn't actually merged. It was superseded by their own commit. Technically someone could re-open that PR and push something else to that branch. It's also not possible to _see_ that the change is essentially the same without going and looking at that PR and comparing the two changes.. whereas it's very easy to take the `.patch` off the link I provided, look at the commit, see it's in `master` and be happy.
