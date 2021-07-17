From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.importCargoLock: add an assert for old Cargo.locks
Date: Sat, 17 Jul 2021 22:02:51 +0000
Message-ID: <130462.rc671748751@nixpkgs.nixlore.dev>
In-Reply-To: <130462.rc671743725@nixpkgs.nixlore.dev>
References: <130462@nixpkgs.nixlore.dev> <130462.rc671743725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130462#discussion_r671748751
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -63,7 +63,13 @@ let
> [...]
> -  fetchCrate = pkg: fetchurl {
> +  fetchCrate = pkg:
> +    assert lib.assertMsg (pkg ? checksum)
> +      ''
> +      package ${pkg.name} does not have a checksum.
> +      Please note that the Cargo.lock format where checksums used to be listed under [metadata] is not supported.
> +      If that is the case, running `cargo update` with a recent toolchain will automatically update the format along with the crate's depenendencies.'';
> +    fetchurl {

I indented the attrs in the args passed to fetchurl instead of deindenting fetchurl, to keep fetchurl one level deeper than fetchCrate
