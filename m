From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Sat, 03 Apr 2021 00:24:07 +0000
Message-ID: <112477.rc606529386@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc606372243@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc606372243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r606529386
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
> @@ -1,34 +1,49 @@
> [...]
> -  inherit src;
> -
>    MIX_ENV = mixEnv;
>    MIX_DEBUG = if debug then 1 else 0;
>    DEBUG = if debug then 1 else 0; # for rebar3
> -
> -  configurePhase = ''
> +  # the api with `mix local.rebar rebar path` makes a copy of the binary

That would be good. Since this is an external API, I don't know how much we can influence it.
However, that line of doc was just put as information here.
The idea was to explain the choice made in not using that API.
