From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add `beamDeps` argument to `rebar3Relx`
Date: Fri, 21 May 2021 08:09:23 +0000
Message-ID: <123384.rc636723242@nixpkgs.nixlore.dev>
In-Reply-To: <123384.rc633682212@nixpkgs.nixlore.dev>
References: <123384@nixpkgs.nixlore.dev> <123384.rc633682212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123384#discussion_r636723242
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/rebar3-release.nix b/pkgs/development/beam-modules/rebar3-release.nix
> @@ -27,28 +29,38 @@ let
> [...]
>      propagatedBuildInputs = [checkouts];
>  
>      dontStrip = true;
>  
>      inherit src;
>  
> -    setupHook = writeText "setupHook.sh" ''
> -       addToSearchPath ERL_LIBS "$1/lib/erlang/lib/"

Sounds good! Yea the documentation definitely needs some work. If it's OK I'd like to merge this first, then erlang-nix/rebar3_nix#2 (@gleber when you get a minute :)), then perhaps set up an example under `erlang-nix` for each type of rebar3 project people might want to build, so that we can link there from the docs (maybe we can even have the examples in nixpkgs so that CI can check for regressions)?
