From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildRustPackage: factor out setting up .cargo/config to cargoSetupHook
Date: Tue, 09 Feb 2021 14:25:26 +0000
Message-ID: <112500.rc572926251@nixpkgs.nixlore.dev>
In-Reply-To: <112500.rc572869081@nixpkgs.nixlore.dev>
References: <112500@nixpkgs.nixlore.dev> <112500.rc572869081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112500#discussion_r572926251
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -237,6 +237,104 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    repo = pname;
> +    rev = "python-v${version}";
> +    hash = "sha256-rQ2hRV52naEf6PvRsWVCTN7B1oXAQGmnpJw4iIdhamw=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit src sourceRoot;
> +    name = "${pname}-${version}";

Two motivations:

1. `buildRustPackage` also passes `name`.
2. When upgrading the package you only have to invalidate the `src` fetcher hash. Since the version bump changes `name`, `fetchCargoTarball` will rebuild the vendor tarball and then there will be a hash mismatch.

I guess the downside is that it goes against the idea of a fixed-output derivation (why rebuild the vendor tarball if the dependencies didn't change?).
