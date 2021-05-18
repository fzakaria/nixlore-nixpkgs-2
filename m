From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add `beamDeps` argument to `rebar3Relx`
Date: Tue, 18 May 2021 11:49:40 +0000
Message-ID: <123384.rc634301752@nixpkgs.nixlore.dev>
In-Reply-To: <123384.rc633682212@nixpkgs.nixlore.dev>
References: <123384@nixpkgs.nixlore.dev> <123384.rc633682212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123384#discussion_r634301752
X-GitHub-Login: happysalada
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

I see, what you are saying is essentially that not only dependencies need to be available at build time, they need to be bundled in the release. It's the same for elixir actually.
You don't seem to be copying those dependencies anywhere though?
How does rebar know how to access them? Is that what is happening in that small hook? You are giving the location of the dependencies by overriding the rebar.lock?
