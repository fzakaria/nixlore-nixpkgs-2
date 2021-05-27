From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support direct use of Cargo.lock
Date: Thu, 27 May 2021 10:57:00 +0000
Message-ID: <122158.rc640515353@nixpkgs.nixlore.dev>
In-Reply-To: <122158.patch.b3969f3ad793@nixpkgs.nixlore.dev>
References: <122158@nixpkgs.nixlore.dev> <122158.patch.b3969f3ad793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122158#discussion_r640515353
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -107,6 +107,53 @@ rustPlatform.buildRustPackage rec {
> [...]
> +
> +  # ...
> +}
> +
> +```
> +
> +The output hash can be obtained by initially leaving the hash out and building
> +the derivation. Nix will then report the expected hash.

I think menitoning `lib.fakeSha256` is slightly less hacky.

```suggestion
The output hash can be obtained by first setting it to `lib.fakeSha256` and building
the derivation. Nix will then report the correct hash.
```
