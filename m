From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbangla-keyboard: init at 2.0.0
Date: Sun, 17 Jul 2022 21:38:33 +0000
Message-ID: <181871.rc922898768@nixpkgs.nixlore.dev>
In-Reply-To: <181871.rc922894898@nixpkgs.nixlore.dev>
References: <181871@nixpkgs.nixlore.dev> <181871.rc922894898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181871#discussion_r922898768
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openbangla-keyboard/default.nix b/pkgs/applications/misc/openbangla-keyboard/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    cargo
> +    rustc
> +    rustPlatform.cargoSetupHook

I don't think `rustPlatform` has these two attributes, [`makeRustPlatform`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/rust/make-rust-platform.nix) does not list them and tab complete in the repl doesnt either

```
nix-repl> a = import ./. { } 

nix-repl> a.rustPlatform.
a.rustPlatform.bindgenHook        a.rustPlatform.cargoCheckHook     a.rustPlatform.fetchCargoTarball  a.rustPlatform.rust
a.rustPlatform.buildRustPackage   a.rustPlatform.cargoInstallHook   a.rustPlatform.importCargoLock    a.rustPlatform.rustLibSrc
a.rustPlatform.cargoBuildHook     a.rustPlatform.cargoSetupHook     a.rustPlatform.maturinBuildHook   a.rustPlatform.rustcSrc

```
