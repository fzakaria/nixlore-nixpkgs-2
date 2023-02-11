From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustup: build only with 2/3 of the cores to avoid OOM
Date: Sat, 11 Feb 2023 20:27:19 +0000
Message-ID: <215871.rc1103691698@nixpkgs.nixlore.dev>
In-Reply-To: <215871.patch.a91d93468470@nixpkgs.nixlore.dev>
References: <215871@nixpkgs.nixlore.dev> <215871.patch.a91d93468470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215871#discussion_r1103691698
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rustup/default.nix b/pkgs/development/tools/rust/rustup/default.nix
> @@ -57,6 +57,16 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
> +  # Currently rustup requires 1GB per compile thread, which exceed's some
> +  # contributors memory. Therefore we limit parallism to 2/3 of the available
> +  # cores. This is a bit adhoc based on current common hardware configuration
> +  # and might need to be adjusted in future.
> +  preBuild = ''
> +    if [[ "$NIX_BUILD_CORES" -ge "$(nproc)" ]]; then
> +      (( NIX_BUILD_CORES = $(nproc) * 66 / 100 ))

An alternative might be to use memory but this seems to be linux specific (i.e. the free program) whereas `nproc` is part of coreutils. Also makes the code simpler.
