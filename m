From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] incremental builds: add derivation override functions
Date: Mon, 19 Dec 2022 13:55:26 +0000
Message-ID: <167670.rc1052225075@nixpkgs.nixlore.dev>
In-Reply-To: <167670.patch.6db96122047f@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev> <167670.patch.6db96122047f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670#discussion_r1052225075
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-incremental.nix b/pkgs/build-support/build-incremental.nix
> @@ -0,0 +1,54 @@
> [...]
> +  mkIncrementalBuild = drv: previousBuildArtifacts: drv.overrideAttrs (old: {
> +    preBuild = (old.preBuild or "") + ''
> +      set +e
> +      diff -ur ${previousBuildArtifacts}/sources ./ > sourceDifference.patch
> +      set -e
> +      shopt -s extglob
> +      rm -r !("sourceDifference.patch")
> +      ls -al .

Is this still useful?
