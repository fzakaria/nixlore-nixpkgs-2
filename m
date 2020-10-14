From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Wed, 14 Oct 2020 08:36:44 +0000
Message-ID: <95542.rc504500893@nixpkgs.nixlore.dev>
In-Reply-To: <95542.rc504365670@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev> <95542.rc504365670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#discussion_r504500893
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/sysroot/default.nix b/pkgs/build-support/rust/sysroot/default.nix
> @@ -0,0 +1,47 @@
> +{ stdenv, rust, rustPlatform, buildPackages }:
> +
> +{ shortTarget, originalCargoToml, target, RUSTFLAGS }:
> +
> +let rustSrc = stdenv.mkDerivation {

Yes. The problem is that `rustPlatform.rustcSrc` deletes the `tools` directory (see below). Should I add a parameter (defaulting to current behavior) to `rustcSrc` to determine if the tools directory is deleted)

https://github.com/NixOS/nixpkgs/blob/359ac19b17085a6957b48d8e409ebc0e8f3b1daf/pkgs/development/compilers/rust/rust-src.nix#L9
