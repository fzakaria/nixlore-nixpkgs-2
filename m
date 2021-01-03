From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beam-modules: add fetch-mix-deps
Date: Sun, 03 Jan 2021 03:12:23 +0000
Message-ID: <107440.rc550949096@nixpkgs.nixlore.dev>
In-Reply-To: <107440.rc550342736@nixpkgs.nixlore.dev>
References: <107440@nixpkgs.nixlore.dev> <107440.rc550342736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107440#discussion_r550949096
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

I ended up removing the export of the .hex folder.
Here is what I tried.
- giving a .hex folder as an input so that the downloaded files could be used as cache. The problem with that is that if you just give a path name, the output would not be fixed. What I ended up thinking was that the caching step should be taken care of when the process of getting and storing dependency is going through the nix store.
