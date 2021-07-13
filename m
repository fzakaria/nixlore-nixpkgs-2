From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebar3: skip failing tests on M1 chip
Date: Tue, 13 Jul 2021 21:45:07 +0000
Message-ID: <130074.rc669131810@nixpkgs.nixlore.dev>
In-Reply-To: <130074.patch.904f9ecc36c2@nixpkgs.nixlore.dev>
References: <130074@nixpkgs.nixlore.dev> <130074.patch.904f9ecc36c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130074#discussion_r669131810
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/rebar3/default.nix b/pkgs/development/tools/build-managers/rebar3/default.nix
> @@ -39,6 +39,8 @@ let
>        HOME=. escript bootstrap
>      '';
>  
> +    patches = if (stdenv.isDarwin && stdenv.isAarch64) then [ ./m1-tests-skip.patch ] else [];

```suggestion
    patches = lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [ ./m1-tests-skip.patch ];
```
Can we apply this patch uncondtionally? Otherwise it will bitrot.
