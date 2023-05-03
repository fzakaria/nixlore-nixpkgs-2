From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gurk-rs: 0.3.0 -> 0.4.0
Date: Wed, 03 May 2023 20:05:02 +0000
Message-ID: <229522.rc1184201525@nixpkgs.nixlore.dev>
In-Reply-To: <229522.rc1183024369@nixpkgs.nixlore.dev>
References: <229522@nixpkgs.nixlore.dev> <229522.rc1183024369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229522#discussion_r1184201525
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix b/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix
> @@ -23,12 +23,7 @@ rustPlatform.buildRustPackage rec {
> [...]
>      lockFile = ./Cargo.lock;
> -    outputHashes = {
> -      "curve25519-dalek-3.2.1" = "sha256-T/NGZddFQWq32eRu6FYfgdPqU8Y4Shi1NpMaX4GeQ54=";
> -      "libsignal-protocol-0.1.0" = "sha256-gapAurbs/BdsfPlVvWWF7Ai1nXZcxCW8qc5gQdbnthM=";
> -      "libsignal-service-0.1.0" = "sha256-CrfTdUcxP591pigS2069gEjzy5jSRz7mHORLCodQDSE=";
> -      "presage-0.3.0" = "sha256-Ptyjf5/SI8ftjiIxK+gVya5Cmv5sOBmWXM8ZveVV7Pc=";
> -    };
> +    allowBuiltinFetchGit = true;

Hmm, thank you. I guess I misunderstood this [section](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#importing-a-cargolock-file-importing-a-cargolock-file).
