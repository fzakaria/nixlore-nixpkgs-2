From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support direct use of Cargo.lock
Date: Mon, 17 May 2021 13:40:33 +0000
Message-ID: <122158.rc633540141@nixpkgs.nixlore.dev>
In-Reply-To: <122158.patch.b3969f3ad793@nixpkgs.nixlore.dev>
References: <122158@nixpkgs.nixlore.dev> <122158.patch.b3969f3ad793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122158#discussion_r633540141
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
> +      "finalfusion-0.14.0" = "17f4bsdzpcshwh74w5z119xjy2if6l2wgyjy56v621skr2r8y904";

Could we add some code that checks if an outputHash is no longer used? It would be good to also error in those cases as we will otherwise accumulate old output hashes over time.
