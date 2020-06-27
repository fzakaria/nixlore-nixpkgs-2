From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: fix cargoBuildFlags
Date: Sat, 27 Jun 2020 22:01:11 +0000
Message-ID: <91689.rc446571643@nixpkgs.nixlore.dev>
In-Reply-To: <91689.rc446569544@nixpkgs.nixlore.dev>
References: <91689@nixpkgs.nixlore.dev> <91689.rc446569544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91689#discussion_r446571643
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rustup/default.nix b/pkgs/development/tools/rust/rustup/default.nix
> @@ -39,7 +39,9 @@ rustPlatform.buildRustPackage rec {
>      )
>    ];
>  
> -  doCheck = !stdenv.isAarch64 && !stdenv.isDarwin;
> +  # Disable tests until they can be run with --features no-self-update

The tests fail when `no-self-update` is enabled, so I don’t think this will fix it?
I’ll create an issue upstream in the next days.
