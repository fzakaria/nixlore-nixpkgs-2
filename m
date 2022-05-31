From: "kaldonir" <kaldonir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] incremental builds: add derivation override functions
Date: Tue, 31 May 2022 13:10:33 +0000
Message-ID: <167670.rc885618352@nixpkgs.nixlore.dev>
In-Reply-To: <167670.patch.6db96122047f@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev> <167670.patch.6db96122047f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670#discussion_r885618352
X-GitHub-Login: kaldonir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-incremental.nix b/pkgs/build-support/build-incremental.nix
> @@ -0,0 +1,47 @@
> [...]
> +  prepareIncrementalBuild = drv: drv.overrideAttrs (old: {
> +    outputs = (old.outputs or [ "out" ]) ++ [ "incrementalBuildArtifacts" ];
> +    installPhase = pkgs.lib.optionalString (!(builtins.hasAttr "outputs" old)) ''
> +      mkdir -p $out
> +    '' + (old.installPhase or "") + ''
> +      mkdir -p $incrementalBuildArtifacts
> +      cp -r ./* $incrementalBuildArtifacts/
> +    '';

Replacing the `installPhase` like this will break derivations that have no explicit `installPhase`, but `preInstall` or `postInstall` hooks. See https://nixos.org/manual/nixpkgs/stable/#sec-stdenv-phases:

> When overriding a phase, for example installPhase, it is important to start with runHook preInstall and end it with runHook postInstall, otherwise preInstall and postInstall will not be run. Even if you don’t use them directly, it is good practice to do so anyways for downstream users who would want to add a postInstall by overriding your derivation.

Would it make sense to copy the build artifacts in the `pre-` or `postInstall` hook instead, to avoid this pitfall?
