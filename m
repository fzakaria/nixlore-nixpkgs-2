From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry2nix: 1.41.0 -> 1.42.0
Date: Thu, 29 Jun 2023 13:52:03 +0000
Message-ID: <240439.rc1246653166@nixpkgs.nixlore.dev>
In-Reply-To: <240439.patch.5253398b78bd@nixpkgs.nixlore.dev>
References: <240439@nixpkgs.nixlore.dev> <240439.patch.5253398b78bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240439#discussion_r1246653166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix
> @@ -212,7 +212,7 @@ lib.composeManyExtensions [
>              nativeBuildInputs = with pkgs;
>                (old.nativeBuildInputs or [ ])
>                  ++ lib.optionals (lib.versionAtLeast old.version "4")
> -                [ rustc cargo rustPlatform.cargoSetupHook self.setuptools-rust ];
> +                (with pkgs.rustPlatform; [ rust.rustc rust.cargo cargoSetupHook self.setuptools-rust ]);

same here with the rust changes
