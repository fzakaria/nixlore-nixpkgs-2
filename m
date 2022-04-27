From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release.nix: build Musl native bootstrap tools
Date: Wed, 27 Apr 2022 04:25:49 +0000
Message-ID: <169793.rc859366028@nixpkgs.nixlore.dev>
In-Reply-To: <169793.patch.4ad3bba84513@nixpkgs.nixlore.dev>
References: <169793@nixpkgs.nixlore.dev> <169793.patch.4ad3bba84513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169793#discussion_r859366028
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -166,17 +169,17 @@ let
> [...]
> -        genAttrs systemsWithAnySupport
> -          (system: {
> +        genAttrs (map (p: p.config) platformsWithAnySupport)
> +          (config: {
>              inherit
>                (import ../stdenv/linux/make-bootstrap-tools.nix {
> -                localSystem = { inherit system; };
> +                localSystem = { inherit config; };

Hmm, don't want `systemsWithAnySupport` to make a 2-component `config`. I guess either make it a proper `config` to match, or do something a good bit more complex.
