From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Thu, 23 Jun 2022 09:48:44 +0000
Message-ID: <177578.rc904818039@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901782894@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901782894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r904818039
X-GitHub-Login: SuperSandro2000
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

> Not everyone is aware of internet connectivity being disallowed within the nix build sandbox.

I hope everybody is. This is a vital part of how nix build works and we don't need to educate people so deep in code. This should be part of an entry level documentation that gives an overview over everything.

> But even if you assume they are, they're not necessarily aware that running the `buildPhase` without having run the `configureNugetStep` results in internet access

I am not sure how someone could do this by accident without modifying the derivation first.
