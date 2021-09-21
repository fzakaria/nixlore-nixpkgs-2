From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] document `cargoLock.lockFileContents`
Date: Tue, 21 Sep 2021 14:29:02 +0000
Message-ID: <138801.rc713099771@nixpkgs.nixlore.dev>
In-Reply-To: <138801.patch.02e3cd013038@nixpkgs.nixlore.dev>
References: <138801@nixpkgs.nixlore.dev> <138801.patch.02e3cd013038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138801#discussion_r713099771
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -122,16 +122,38 @@ rustPlatform.buildRustPackage rec {
> [...]
>  This will retrieve the dependencies using fixed-output derivations from
> -the specified lockfile. Note that setting `cargoLock.lockFile` doesn't
> -add a `Cargo.lock` to your `src`, and a `Cargo.lock` is still required
> -to build a rust package. A simple fix is to use:
> +the specified lockfile.
> +
> +Alternatively, `cargoLock.lockFileContents` can be set to a string of
> +the contents of a `Cargo.lock` file, for example if you need to

I would add in brackets after file something like
`(in case the src Cargo.lock needs patching. This cannot be done in patches, since the patches run after the fetching of the dependencies)`
