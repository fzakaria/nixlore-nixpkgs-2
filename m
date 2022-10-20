From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-show-asm: unbreak on darwin
Date: Thu, 20 Oct 2022 07:13:04 +0000
Message-ID: <196861.rc1000228551@nixpkgs.nixlore.dev>
In-Reply-To: <196861.patch.0a66a6bbe222@nixpkgs.nixlore.dev>
References: <196861@nixpkgs.nixlore.dev> <196861.patch.0a66a6bbe222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196861#discussion_r1000228551
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-show-asm/default.nix b/pkgs/development/tools/rust/cargo-show-asm/default.nix
> @@ -21,14 +24,25 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoHash = "sha256-S7OpHNjiTfQg7aPmHEx6Q/OV5QA9pB29F3MTIeiLAXg=";
>  
> -  nativeBuildInputs = [ pkg-config installShellFiles ];
> -  buildInputs = [ openssl ];
> +  nativeBuildInputs = [
> +    curl.dev

Is both `curl.dev` and `curl` below required? Using it in both `nativeBuildInputs` and `buildInputs` is kind of weird.
