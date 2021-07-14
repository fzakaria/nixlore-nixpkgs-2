From: "jaen" <jaen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebar3: skip failing tests on M1 chip
Date: Wed, 14 Jul 2021 14:04:54 +0000
Message-ID: <130074.rc669646966@nixpkgs.nixlore.dev>
In-Reply-To: <130074.rc669131810@nixpkgs.nixlore.dev>
References: <130074@nixpkgs.nixlore.dev> <130074.rc669131810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130074#discussion_r669646966
X-GitHub-Login: jaen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/rebar3/default.nix b/pkgs/development/tools/build-managers/rebar3/default.nix
> @@ -39,6 +39,8 @@ let
>        HOME=. escript bootstrap
>      '';
>  
> +    patches = if (stdenv.isDarwin && stdenv.isAarch64) then [ ./m1-tests-skip.patch ] else [];

I can, but I don't quite understand how this differs if it's still an if underneath? Does it somehow affect what ends up in the store and using `lib.optionals` makes sure that someone won't lose the file even if they're not on an M1?
