From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildRustPackage: factor out cargoCheckHook and cargoInstallHook
Date: Thu, 25 Feb 2021 23:49:19 +0000
Message-ID: <113193.rc583285385@nixpkgs.nixlore.dev>
In-Reply-To: <113193.rc582500899@nixpkgs.nixlore.dev>
References: <113193@nixpkgs.nixlore.dev> <113193.rc582500899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113193#discussion_r583285385
X-GitHub-Login: Ma27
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

I don't know how many packages are out there using that, but I added this to work around issues with packages where `cargo test` only works with `debug`, so this shouldn't be dropped entirely IMHO.
