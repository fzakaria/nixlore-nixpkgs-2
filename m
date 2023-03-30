From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruff: 0.0.259 -> 0.0.260
Date: Thu, 30 Mar 2023 01:34:21 +0000
Message-ID: <223802.rc1152642442@nixpkgs.nixlore.dev>
In-Reply-To: <223802.patch.f71938458108@nixpkgs.nixlore.dev>
References: <223802@nixpkgs.nixlore.dev> <223802.patch.f71938458108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223802#discussion_r1152642442
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ruff/default.nix b/pkgs/development/tools/ruff/default.nix
> @@ -38,9 +38,7 @@ rustPlatform.buildRustPackage rec {
>    ];
>  
>    cargoBuildFlags = [ "--package=ruff_cli" ];
> -
> -  # building tests fails with `undefined symbols`
> -  doCheck = false;
> +  cargoTestFLags = cargoBuildFlags;

```suggestion
  cargoTestFlags = cargoBuildFlags;
```
