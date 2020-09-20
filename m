From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mock-open: 1.3.1 -> 1.4.0
Date: Sun, 20 Sep 2020 10:04:05 +0000
Message-ID: <98313.rc491675395@nixpkgs.nixlore.dev>
In-Reply-To: <98313.rc491672668@nixpkgs.nixlore.dev>
References: <98313@nixpkgs.nixlore.dev> <98313.rc491672668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98313#discussion_r491675395
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mock-open/default.nix b/pkgs/development/python-modules/mock-open/default.nix
> @@ -1,17 +1,25 @@
> [...]
> +    sha256 = "0qlz4y8jqxsnmqg03yp9f87rmnjrvmxm5qvm6n1218gm9k5dixbm";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "ascii-only.patch";
> +      url = "https://github.com/das-g/mock-open/commit/521ff260da127949fe4aceff1667cba223c5b07b.patch";
> +      sha256 = "0ampbhk7kwkn0q5d2h9wrflkr8fji2bybmdck4qdzw1qkslfwwrn";

I'd make py2-only because any patch has the possibility to cause problems that stop us auto-bumping.
