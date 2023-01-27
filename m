From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Setuptools rust hook for cross compilation
Date: Fri, 27 Jan 2023 14:42:14 +0000
Message-ID: <212795.rc1089039126@nixpkgs.nixlore.dev>
In-Reply-To: <212795.rc1088912822@nixpkgs.nixlore.dev>
References: <212795@nixpkgs.nixlore.dev> <212795.rc1088912822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212795#discussion_r1089039126
X-GitHub-Login: Cynerd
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

I take it that I won't touch it for now because I do not know much about it.
