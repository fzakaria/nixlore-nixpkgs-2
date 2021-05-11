From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRebar3: use `rebar3 bare compile`
Date: Tue, 11 May 2021 21:36:40 +0000
Message-ID: <122633.rc630557098@nixpkgs.nixlore.dev>
In-Reply-To: <122633.patch.02ddfcc775e2@nixpkgs.nixlore.dev>
References: <122633@nixpkgs.nixlore.dev> <122633.patch.02ddfcc775e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122633#discussion_r630557098
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-rebar3.nix b/pkgs/development/beam-modules/build-rebar3.nix
> @@ -52,29 +49,19 @@ let
> [...]
>        mkdir -p "$out/lib/erlang/lib/${name}-${version}"
>        for reldir in src ebin priv include; do
> -        fd="_build/default/lib/${name}/$reldir"
> -        [ -d "$fd" ] || continue
> -        cp -Hrt "$out/lib/erlang/lib/${name}-${version}" "$fd"
> -        success=1
> +        [ -d "$reldir" ] || continue
> +        cp -Hrt "$out/lib/erlang/lib/${name}-${version}" "$reldir"

Please add a comment that use of `$out/lib/erlang/lib/` is a location chosen in Nixpkgs ecosystem as a convention to store compiled *.beam files.
