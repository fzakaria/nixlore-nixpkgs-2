From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Fri, 15 Jan 2021 04:58:35 +0000
Message-ID: <108562.rc557862367@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc553388694@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc553388694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r557862367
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

I managed to get the override removed by using `makeWrapper` during the environment's building, so now there is no need to decompress the tarball anymore. 

Now, if there is a non-octave package run-time dependency, it should be placed in `propagatedBuildInputs` and a reference to those packages will be made in the wrapper that is generated in `wrapper.nix` and `wrap.sh` now.

If there is a run-time dependency on another octave package, it should be placed elsewhere (right now the name I've decided on is `requiredOctavePackages`), which will install the required package into octave alongside the one that was manually specified.
