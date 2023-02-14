From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: publish sbom of rust dependencies
Date: Tue, 14 Feb 2023 21:37:33 +0000
Message-ID: <216355.rc1106407371@nixpkgs.nixlore.dev>
In-Reply-To: <216355.rc1106355746@nixpkgs.nixlore.dev>
References: <216355@nixpkgs.nixlore.dev> <216355.rc1106355746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216355#discussion_r1106407371
X-GitHub-Login: winterqt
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
> +      name = "${name}-sbom.json";

Preferably, we'd do `name = "${pname}-{version}.json"`, to keep the extension.
