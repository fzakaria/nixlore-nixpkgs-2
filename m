From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildRustPackage: factor out cargoCheckHook and cargoInstallHook
Date: Thu, 25 Feb 2021 03:35:03 +0000
Message-ID: <113193.rc582500899@nixpkgs.nixlore.dev>
In-Reply-To: <113193.patch.1df80d2bade9@nixpkgs.nixlore.dev>
References: <113193@nixpkgs.nixlore.dev> <113193.patch.1df80d2bade9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113193#discussion_r582500899
X-GitHub-Login: bobrik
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

Seems like you changed:

* `${lib.optionalString (checkType == "release") "--release"}` ->  `--${cargoBuildType}`

But there are crates out there that on `checkType`, like `cargo-deb`. There may be others too.
