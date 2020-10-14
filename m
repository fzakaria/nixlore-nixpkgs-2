From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Wed, 14 Oct 2020 02:38:32 +0000
Message-ID: <95542.rc504365670@nixpkgs.nixlore.dev>
In-Reply-To: <95542.patch.512458c68a18@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev> <95542.patch.512458c68a18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#discussion_r504365670
X-GitHub-Login: Ericson2314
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

Did you try using `rustPlatform.rustcSrc` for this?
