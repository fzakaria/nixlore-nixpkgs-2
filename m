From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: publish sbom of rust dependencies
Date: Tue, 14 Feb 2023 21:23:22 +0000
Message-ID: <216355.rc1106395588@nixpkgs.nixlore.dev>
In-Reply-To: <216355.rc1106231569@nixpkgs.nixlore.dev>
References: <216355@nixpkgs.nixlore.dev> <216355.rc1106231569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216355#discussion_r1106395588
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -154,7 +155,28 @@ stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "carg
>  
>    strictDeps = true;
>  
> -  passthru = { inherit cargoDeps; } // (args.passthru or {});
> +  passthru = {
> +    inherit cargoDeps;
> +    sbom = stdenv.mkDerivation {

Does this sbom include all dependencies (including e.g. C libraries), or just Rust libraries?  If just Rust, maybe calling it `sbom` or `sbom.cyclonedx` would be confusing, since that sounds like something not language-specific?
