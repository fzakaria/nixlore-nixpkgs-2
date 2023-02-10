From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.importCargoLock: add support for v1 lock files
Date: Fri, 10 Feb 2023 04:05:53 +0000
Message-ID: <215629.rc1102252882@nixpkgs.nixlore.dev>
In-Reply-To: <215629.rc1102248517@nixpkgs.nixlore.dev>
References: <215629@nixpkgs.nixlore.dev> <215629.rc1102248517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215629#discussion_r1102252882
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

> Fun fact: there is no version key until v3

TIL `version = 2` isn't a thing, this is probably the only way to implement this then.

> That begs the question as to if I should add some sort of comment explaining this 

It would be helpful to comment that `pkg.checksum` is for v2/v3 and `metadata` is for v1, It's up to you if you want to add the comments
