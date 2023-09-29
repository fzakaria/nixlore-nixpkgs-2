From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkadot: 1.0.0 -> 1.1.0
Date: Fri, 29 Sep 2023 08:56:25 +0000
Message-ID: <257419.rc1341096266@nixpkgs.nixlore.dev>
In-Reply-To: <257419.patch.6caacd0d8143@nixpkgs.nixlore.dev>
References: <257419@nixpkgs.nixlore.dev> <257419.patch.6caacd0d8143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257419#discussion_r1341096266
X-GitHub-Login: asymmetric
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

Should these only be added when the target platform is wasm?
