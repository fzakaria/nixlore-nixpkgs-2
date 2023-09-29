From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkadot: 1.0.0 -> 1.1.0
Date: Fri, 29 Sep 2023 11:04:50 +0000
Message-ID: <257419.rc1341232921@nixpkgs.nixlore.dev>
In-Reply-To: <257419.rc1341096266@nixpkgs.nixlore.dev>
References: <257419@nixpkgs.nixlore.dev> <257419.rc1341096266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257419#discussion_r1341232921
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/polkadot/default.nix b/pkgs/applications/blockchains/polkadot/default.nix
> @@ -31,48 +32,41 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  # https://github.com/rust-secure-code/cargo-auditable/issues/66
> +  doCheck = false;
>  
> -  nativeBuildInputs = [ rustPlatform.bindgenHook ];
> +  nativeBuildInputs = [
> +    rustPlatform.bindgenHook
> +    rustc-wasm32
> +    rustc-wasm32.llvmPackages.lld

The target platform for the runtime is always Wasm (regardless of the host), the polkadot binary includes a Wasm VM. If you want to learn more about this check here: https://docs.substrate.io/learn/architecture/ (this polkadot implementation is built using the substrate framework)
