From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] incremental builds: add derivation override functions
Date: Tue, 31 May 2022 13:20:00 +0000
Message-ID: <167670.rc885629612@nixpkgs.nixlore.dev>
In-Reply-To: <167670.rc885618352@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev> <167670.rc885618352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670#discussion_r885629612
X-GitHub-Login: roberth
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

In fact, this PR could be implemented by registering a `pre`- or `postInstall` hook instead of doing this.

@messemar Did you consider cutting off the entire build at the install phase, and having only the incremental build artifacts as an output? This would avoid problems caused by a non-idempotent original `installPhase`, such as `mv foo $out/`. It also wastes less space, because the original outputs aren't actually used anyway.
