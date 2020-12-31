From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beam-modules: add fetch-mix-deps
Date: Thu, 31 Dec 2020 03:15:27 +0000
Message-ID: <107440.rc550385076@nixpkgs.nixlore.dev>
In-Reply-To: <107440.rc550342736@nixpkgs.nixlore.dev>
References: <107440@nixpkgs.nixlore.dev> <107440.rc550342736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107440#discussion_r550385076
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
> @@ -0,0 +1,41 @@
> [...]
> +  MIX_ENV = mixEnv;
> +  MIX_REBAR = "${rebar}/bin/rebar";
> +  MIX_REBAR3 = "${rebar3}/bin/rebar3";
> +  MIX_DEBUG = if debug then 1 else 0;
> +
> +  configurePhase = ''
> +    mkdir -p $out/deps
> +    mkdir -p $out/.hex

Since the .hex contains all the tarballs, I was thinking it could be re-used for caching. I have to admit I'm not sure how to do that.
The idea being that if we that gets deleted, then on a new build, we need to re-download all the dependencies again.
