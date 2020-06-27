From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: fix cargoBuildFlags
Date: Sat, 27 Jun 2020 21:33:57 +0000
Message-ID: <91689.rc446569544@nixpkgs.nixlore.dev>
In-Reply-To: <91689.patch.226b405b3f1e@nixpkgs.nixlore.dev>
References: <91689@nixpkgs.nixlore.dev> <91689.patch.226b405b3f1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91689#discussion_r446569544
X-GitHub-Login: Mic92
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

This might be a fix:

```nix
checkType = "debug";
```
