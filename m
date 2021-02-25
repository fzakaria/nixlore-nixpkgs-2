From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildRustPackage: factor out cargoCheckHook and cargoInstallHook
Date: Thu, 25 Feb 2021 06:18:39 +0000
Message-ID: <113193.rc582571725@nixpkgs.nixlore.dev>
In-Reply-To: <113193.rc582500899@nixpkgs.nixlore.dev>
References: <113193@nixpkgs.nixlore.dev> <113193.rc582500899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113193#discussion_r582571725
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/cargo-check-hook.sh b/pkgs/build-support/rust/hooks/cargo-check-hook.sh
> @@ -0,0 +1,41 @@
> [...]
> +
> +    if [[ -z ${dontUseCargoParallelTests-} ]]; then
> +        threads=$NIX_BUILD_CORES
> +    else
> +        threads=1
> +    fi
> +
> +    argstr="--${cargoBuildType} --target @rustTargetPlatformSpec@ --frozen";

This is an oversight. We should pass `checkType` as `cargoCheckType` and then use that in the hook.
