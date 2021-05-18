From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add `beamDeps` argument to `rebar3Relx`
Date: Tue, 18 May 2021 15:14:17 +0000
Message-ID: <123384.rc634483586@nixpkgs.nixlore.dev>
In-Reply-To: <123384.rc633682212@nixpkgs.nixlore.dev>
References: <123384@nixpkgs.nixlore.dev> <123384.rc633682212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123384#discussion_r634483586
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

My understanding of what happens (which might be incomplete) is that `buildRebar3` has [the same setup hook](https://github.com/NixOS/nixpkgs/blob/e097fa08c8c6908d3ed80952e30d6c984241fbd4/pkgs/development/beam-modules/build-rebar3.nix#L45). This ends up in a file in the final derivation under `nix-support/setup-hook`. When this derivation is added to `buildInputs`, as we do here (via `beamDeps`), [the setup hook will be executed](https://github.com/NixOS/nixpkgs/blob/e097fa08c8c6908d3ed80952e30d6c984241fbd4/pkgs/stdenv/generic/setup.sh#L499-L502), adding the libraries to `ERL_LIBS`, where rebar3 is able to find them and copy them into the final escript/release.
