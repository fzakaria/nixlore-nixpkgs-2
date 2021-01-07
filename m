From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Thu, 07 Jan 2021 19:09:40 +0000
Message-ID: <108562.rc553527090@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc553388694@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc553388694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r553527090
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/symbolic/default.nix b/pkgs/development/octave-modules/symbolic/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +}).overrideAttrs (oldAttrs: rec {
> +  dontUnpack = false;
> +  buildPhase = ''
> +      substituteInPlace inst/private/defaultpython.m --replace python3 ${pythonEnv}/bin/python
> +    '';
> +  dontInstall = false;
> +  installPhase = ''
> +      mkdir -p $out

See https://github.com/NixOS/nixpkgs/pull/108562/commits/17b08c0843c4d51c10e32d45a40e9fb19ea824d7

I am unsure if `symbolic`'s override needs to have those hooks present. 
What I would really prefer to do is completely change `buildPhase` and add an `installPhase` for `symbolic`.
