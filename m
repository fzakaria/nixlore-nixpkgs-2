From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcash: 5.3.0 -> 5.3.2
Date: Wed, 01 Feb 2023 20:19:29 +0000
Message-ID: <208921.rc1093690816@nixpkgs.nixlore.dev>
In-Reply-To: <208921.rc1092762382@nixpkgs.nixlore.dev>
References: <208921@nixpkgs.nixlore.dev> <208921.rc1092762382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208921#discussion_r1093690816
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/zcash/default.nix b/pkgs/applications/blockchains/zcash/default.nix
> @@ -20,13 +41,21 @@ rustPlatform.buildRustPackage.override { inherit stdenv; } rec {
> [...]
> +  cargoHash = "sha256-u9bulmUeoQibNJIB/DP3wosaPVUJeDs9K4DlR+zu3Ug=";
>  
> -  nativeBuildInputs = [ autoreconfHook cargo cxx-rs hexdump makeWrapper pkg-config ];
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    cargo
> +    cxx-rs
> +    git

To be clear, you're saying that `git` is not found even though I added it to `nativeBuildInputs`?
