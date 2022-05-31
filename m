From: "messemar" <messemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] incremental builds: add derivation override functions
Date: Tue, 31 May 2022 13:52:51 +0000
Message-ID: <167670.rc885668787@nixpkgs.nixlore.dev>
In-Reply-To: <167670.rc885618352@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev> <167670.rc885618352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670#discussion_r885668787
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

It was considered.

My hope was that I can add the `prepareIncremental` artifacts everytime, that they can be used If needed. (considering more memory consumption) and then just pick a version to add some patches.
