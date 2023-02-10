From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.importCargoLock: add support for v1 lock files
Date: Fri, 10 Feb 2023 03:54:16 +0000
Message-ID: <215629.rc1102248517@nixpkgs.nixlore.dev>
In-Reply-To: <215629.patch.f8690b85eca0@nixpkgs.nixlore.dev>
References: <215629@nixpkgs.nixlore.dev> <215629.patch.f8690b85eca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215629#discussion_r1102248517
X-GitHub-Login: figsoda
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

we might be able to look at the version key, but this will also do
