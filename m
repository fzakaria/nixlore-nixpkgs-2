From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebar3: skip failing tests on M1 chip
Date: Wed, 14 Jul 2021 14:08:38 +0000
Message-ID: <130074.rc669650133@nixpkgs.nixlore.dev>
In-Reply-To: <130074.rc669131810@nixpkgs.nixlore.dev>
References: <130074@nixpkgs.nixlore.dev> <130074.rc669131810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130074#discussion_r669650133
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/rebar3/default.nix b/pkgs/development/tools/build-managers/rebar3/default.nix
> @@ -39,6 +39,8 @@ let
>        HOME=. escript bootstrap
>      '';
>  
> +    patches = if (stdenv.isDarwin && stdenv.isAarch64) then [ ./m1-tests-skip.patch ] else [];

it is a conditional, yes.
It's a little more idiomatic in nixpkgs, it absolutely does not change the logic with what you had.
