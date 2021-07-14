From: "jaen" <jaen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebar3: skip failing tests on M1 chip
Date: Wed, 14 Jul 2021 14:48:40 +0000
Message-ID: <130074.rc669687287@nixpkgs.nixlore.dev>
In-Reply-To: <130074.rc669131810@nixpkgs.nixlore.dev>
References: <130074@nixpkgs.nixlore.dev> <130074.rc669131810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130074#discussion_r669687287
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

Used optionals and added a comment about removing them on next release
