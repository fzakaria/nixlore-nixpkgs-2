From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify-tui: add collection variant patch
Date: Fri, 08 Jul 2022 11:55:27 +0000
Message-ID: <170915.rc916745987@nixpkgs.nixlore.dev>
In-Reply-To: <170915.rc916254476@nixpkgs.nixlore.dev>
References: <170915@nixpkgs.nixlore.dev> <170915.rc916254476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170915#discussion_r916745987
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify-tui/default.nix b/pkgs/applications/audio/spotify-tui/default.nix
> @@ -11,7 +11,40 @@ rustPlatform.buildRustPackage rec {
> [...]
> -  cargoSha256 = "sha256-iucI4/iMF+uXRlnMttobu4xo3IQXq7tGiSSN8eCrLM0=";
> +  # Use patched rspotify
> +  cargoPatches = [
> +    ./Cargo.lock.patch
> +  ];
> +  patches = [
> +    ./Cargo.toml.patch
> +  ];

As described above, the derivation strangely won't build if the patches are applied through one patch file.
