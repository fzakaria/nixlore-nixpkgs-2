From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support direct use of Cargo.lock
Date: Sun, 09 May 2021 23:21:15 +0000
Message-ID: <122158.rc628957475@nixpkgs.nixlore.dev>
In-Reply-To: <122158.patch.b3969f3ad793@nixpkgs.nixlore.dev>
References: <122158@nixpkgs.nixlore.dev> <122158.patch.b3969f3ad793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122158#discussion_r628957475
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -107,6 +107,53 @@ rustPlatform.buildRustPackage rec {
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "myproject";
> +  version = "1.0.0";
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +    outputHash = {
> +      "finalfusion-0.14.0" = "sha256-BCSPsshTB2G2KV76xwU1LgovewrhF04O5FCz+5texJ0=";

Can we stick with to non-sri hashes for now until the hash-mismatch output in stable nix produces these?
