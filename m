From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Thu, 07 Jan 2021 15:12:41 +0000
Message-ID: <108562.rc553388694@nixpkgs.nixlore.dev>
In-Reply-To: <108562.patch.c45d56ab7e6e@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.patch.c45d56ab7e6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r553388694
X-GitHub-Login: doronbehar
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

Missing hooks... In many other places as well. See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
