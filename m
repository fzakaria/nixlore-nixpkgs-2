From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkshell: amend MANPATH and INFOPATH according to inputs
Date: Mon, 15 Jan 2024 21:35:13 +0000
Message-ID: <234367.rc1452756101@nixpkgs.nixlore.dev>
In-Reply-To: <234367.rc1451601663@nixpkgs.nixlore.dev>
References: <234367@nixpkgs.nixlore.dev> <234367.rc1451601663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234367#discussion_r1452756101
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkshell/default.nix b/pkgs/build-support/mkshell/default.nix
> @@ -28,18 +28,63 @@ let
> [...]
> +    unwrapCC = pkg: if pkg ? cc then unwrapCC pkg.cc else pkg;
> +    docInputs = builtins.concatLists (builtins.attrValues merged)
> +                # grab the unwrapped cc, as wrappers may or may not
> +                # retain doc outputs
> +                ++ (lib.optional (stdenv ? cc) (unwrapCC stdenv.cc))
> +                ++ stdenv.defaultBuildInputs ++ stdenv.defaultNativeBuildInputs
> +                ++ stdenv.initialPath;
> +    docDrvs = lib.unique (builtins.filter lib.isDerivation docInputs);

Simplified, _all_ nix code is evaluated before any build phases is run _(unless you do "import from derivation" which is banned in nixpkgs)_, the result of which is stored in a `.drv` file in the store. Once the `.drv` file is written all relevant nix code must have been evaluated. 

That `.drv` file essentially contains a bunch of build stages as strings, and is _realized_ by `nix-build` either by pulling from the online cache or by performing the build locally. During realization/build the different build stage are executed. `nix-shell` will perform a _partial_ build and stop right before `buildPhase`, and then run `shellHook`. The `shellHook` string is however evaluated before the build, since the shell you build and enter is a derivation.
