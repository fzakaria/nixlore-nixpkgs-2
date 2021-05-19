From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add `beamDeps` argument to `rebar3Relx`
Date: Wed, 19 May 2021 01:32:26 +0000
Message-ID: <123384.rc634853913@nixpkgs.nixlore.dev>
In-Reply-To: <123384.rc633682212@nixpkgs.nixlore.dev>
References: <123384@nixpkgs.nixlore.dev> <123384.rc633682212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123384#discussion_r634853913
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

interesting, I was doubting it would work as easily for mix, but it actually is the exact same behavior.
I made the same PR for mixRelease which is essentially the equivalent of rebar3Relx for mix.
https://github.com/NixOS/nixpkgs/pull/123606
the API of mixRelease is a little different though. I wanted to still accept fixed-output-derivation. I used another name for `beamDeps` as `mixNixDeps`. Not sure if we should harmonize here. I didn't want people to confuse with beamDeps that is actually used in buildMix and has a slightly different behavior.
