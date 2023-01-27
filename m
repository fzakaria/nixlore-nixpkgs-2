From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Setuptools rust hook for cross compilation
Date: Fri, 27 Jan 2023 12:34:39 +0000
Message-ID: <212795.rc1088912822@nixpkgs.nixlore.dev>
In-Reply-To: <212795@nixpkgs.nixlore.dev>
References: <212795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212795#discussion_r1088912822
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix
> @@ -214,7 +214,7 @@ lib.composeManyExtensions [
>              nativeBuildInputs = with pkgs;
>                (old.nativeBuildInputs or [ ])
>                  ++ lib.optionals (lib.versionAtLeast old.version "4")
> -                (with pkgs.rustPlatform; [ rust.rustc rust.cargo cargoSetupHook self.setuptools-rust ]);
> +                [ pkgs.rustPlatform.cargoSetupHook self.setuptools-rust ];

This file has a bit strange workflow and it needs to be upstreamed, too. 

https://github.com/nix-community/poetry2nix
