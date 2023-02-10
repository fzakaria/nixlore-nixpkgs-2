From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.importCargoLock: add support for v1 lock files
Date: Fri, 10 Feb 2023 03:57:46 +0000
Message-ID: <215629.rc1102249812@nixpkgs.nixlore.dev>
In-Reply-To: <215629.rc1102248517@nixpkgs.nixlore.dev>
References: <215629@nixpkgs.nixlore.dev> <215629.rc1102248517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215629#discussion_r1102249812
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -79,17 +81,16 @@ let
>    # We can't use the existing fetchCrate function, since it uses a
>    # recursive hash of the unpacked crate.
>    fetchCrate = pkg:
> -    assert lib.assertMsg (pkg ? checksum) ''
> +    let
> +      checksum = pkg.checksum or parsedLockFile.metadata."checksum ${pkg.name} ${pkg.version} (${pkg.source})";

Fun fact: there is no version key until v3 (see [here](https://github.com/rust-lang/cargo/blob/a49049817d84f1bfd278de4efe52fa4e4fb43e03/src/cargo/core/resolver/resolve.rs#L49) for an explanation), so this is the simplest way (as far as I know, anyways) that handles all current versions of the format.

That begs the question as to if I should add some sort of comment explaining this -- thoughts?
