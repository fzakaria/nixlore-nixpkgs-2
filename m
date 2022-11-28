From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vowpal-wabbit: 9.0.1 -> 9.6.0
Date: Mon, 28 Nov 2022 15:32:07 +0000
Message-ID: <200407.rc1033692379@nixpkgs.nixlore.dev>
In-Reply-To: <200407.rc1033086814@nixpkgs.nixlore.dev>
References: <200407@nixpkgs.nixlore.dev> <200407.rc1033086814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200407#discussion_r1033692379
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/vowpal-wabbit/default.nix b/pkgs/applications/science/machine-learning/vowpal-wabbit/default.nix
> @@ -1,42 +1,42 @@
> [...]
> -    sha256 = "sha256-ZUurY2bmTKKIW4GR4oiIpLxb6DSRUNJI/EyNSOu9D9c=";
> +    sha256 = "sha256-iSsxpeTRZjIhZaYBeoKLHl9j1aBIXWjONmAInmKvU/I=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/VowpalWabbit/vowpal_wabbit/commit/0cb410dfc885ca1ecafd1f8a962b481574fb3b82.patch";
> +      sha256 = "798246d976932a6e278d071fdff0bff57ba994a3aef58926bbf4e0bf6fa09690";

TBH I know nothing about fetchpatch's internals, but ~~I guess~~ **I actually tested** that `?full_index=1` won't change the sha256 in this case -- fetchpatch should likely strip that part before calculating the hash. I will simply suggest the "trust on first use" way to get the correct hash -- give a wrong hash to fetchpatch, try to build and get the correct hash from the error log.
