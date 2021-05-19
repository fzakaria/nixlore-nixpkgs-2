From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add `beamDeps` argument to `rebar3Relx`
Date: Wed, 19 May 2021 16:25:08 +0000
Message-ID: <123384.rc635400785@nixpkgs.nixlore.dev>
In-Reply-To: <123384.rc633682212@nixpkgs.nixlore.dev>
References: <123384@nixpkgs.nixlore.dev> <123384.rc633682212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123384#discussion_r635400785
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

Nice! IMHO the more we can share between `mixRelease` and `rebar3Relx` the better, it sounds like they work very similarly. I was actually just wondering whether we need these arguments (beamDeps/mixNixDeps) at all - maybe `buildInputs` is sufficient?
