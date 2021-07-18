From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.importCargoLock: add an assert for old Cargo.locks
Date: Sun, 18 Jul 2021 14:27:23 +0000
Message-ID: <130462.rc671851103@nixpkgs.nixlore.dev>
In-Reply-To: <130462.patch.23dd37dd5ed2@nixpkgs.nixlore.dev>
References: <130462@nixpkgs.nixlore.dev> <130462.patch.23dd37dd5ed2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130462#discussion_r671851103
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -63,11 +63,17 @@ let
> [...]
> -  fetchCrate = pkg: fetchurl {
> -    name = "crate-${pkg.name}-${pkg.version}.tar.gz";
> -    url = "https://crates.io/api/v1/crates/${pkg.name}/${pkg.version}/download";
> -    sha256 = pkg.checksum;
> -  };
> +  fetchCrate = pkg:
> +    assert lib.assertMsg (pkg ? checksum) ''
> +      package ${pkg.name} does not have a checksum.

```suggestion
      Package ${pkg.name} does not have a checksum.

```
