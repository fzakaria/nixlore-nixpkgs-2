From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.importCargoLock: add support for v1 lock files
Date: Fri, 10 Feb 2023 03:59:00 +0000
Message-ID: <215629.rc1102250247@nixpkgs.nixlore.dev>
In-Reply-To: <215629.patch.f8690b85eca0@nixpkgs.nixlore.dev>
References: <215629@nixpkgs.nixlore.dev> <215629.patch.f8690b85eca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215629#discussion_r1102250247
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -79,17 +81,16 @@ let
> [...]
> +    in
> +    assert lib.assertMsg (checksum != null) ''
>        Package ${pkg.name} does not have a checksum.
> -      Please note that the Cargo.lock format where checksums used to be listed
> -      under [metadata] is not supported.
> -      If that is the case, running `cargo update` with a recent toolchain will
> -      automatically update the format along with the crate's depenendencies.
>      '';

Maybe I should adjust the message to say something like "the lock file may be corrupted, you can generate one with ...", instead of now just leaving it vague?
