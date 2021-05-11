From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRebar3: use `rebar3 bare compile`
Date: Tue, 11 May 2021 23:27:27 +0000
Message-ID: <122633.rc630603317@nixpkgs.nixlore.dev>
In-Reply-To: <122633.patch.02ddfcc775e2@nixpkgs.nixlore.dev>
References: <122633@nixpkgs.nixlore.dev> <122633.patch.02ddfcc775e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122633#discussion_r630603317
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-rebar3.nix b/pkgs/development/beam-modules/build-rebar3.nix
> @@ -52,29 +49,19 @@ let
> [...]
>        runHook preInstall
>        mkdir -p "$out/lib/erlang/lib/${name}-${version}"
>        for reldir in src ebin priv include; do
> -        fd="_build/default/lib/${name}/$reldir"
> -        [ -d "$fd" ] || continue
> -        cp -Hrt "$out/lib/erlang/lib/${name}-${version}" "$fd"
> -        success=1
> +        [ -d "$reldir" ] || continue

Just asking a question since I'm not sure of what was happening before and after.

As I understand it
Before
- in the build phase files are compiled to `_build/default/${name}`
- check for the presence of a specific directory (src ebin priv include) inside the build
- if the directory is there, copy the contents of the directory into the convention defined path
After
- check for the presence of (src ebin priv include) directly inside $src
- if the directory is there, copy it's content too the convention defined path

In this pr does this mean that the bare compile will compile directly into $src and not into _build ?
There is one step I'm missing here.
