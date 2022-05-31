From: "messemar" <messemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] incremental builds: add derivation override functions
Date: Tue, 31 May 2022 13:55:43 +0000
Message-ID: <167670.rc885672083@nixpkgs.nixlore.dev>
In-Reply-To: <167670.rc885618352@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev> <167670.rc885618352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670#discussion_r885672083
X-GitHub-Login: messemar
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

But yes, as its for development use only we can have a cut off after the install phase too.
