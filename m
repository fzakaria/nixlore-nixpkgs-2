From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Mon, 20 Jun 2022 19:23:42 +0000
Message-ID: <177578.rc901953048@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901782894@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901782894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901953048
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono/make-deps.nix b/pkgs/development/tools/godot/mono/make-deps.nix
> @@ -0,0 +1,71 @@
> [...]
> +, writeScriptBin
> +, path
> +, stdenv
> +}:
> +
> +# This can be used to recreate deps.nix. This entails doing things that are not permitted
> +# with a sandboxed Nix build, so instead of building the deps.nix directly, it builds a
> +# script that can be run to generate it.  Thus, to use this derivation, simply do:

I'd rather leave the more elaborate explanation in place.  Not everyone is aware of internet connectivity being disallowed within the nix build sandbox.  But even if you assume they are, they're not necessarily aware that running the `buildPhase` without having run the `configureNugetStep` results in internet access.  I could reword the comments to be clearer about *that* rather than saying "doing things that are not permitted within a sandboxed Nix build".  The comments also explain that this derivation doesn't build deps.nix, but instead builds a script that builds deps.nix.
