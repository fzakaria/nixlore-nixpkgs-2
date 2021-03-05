From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.etebase: 0.31.1 -> 0.31.2, switch away from buildRustPackage
Date: Fri, 05 Mar 2021 01:10:26 +0000
Message-ID: <115049.rc587951296@nixpkgs.nixlore.dev>
In-Reply-To: <115049.patch.65671395da07@nixpkgs.nixlore.dev>
References: <115049@nixpkgs.nixlore.dev> <115049.patch.65671395da07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115049#discussion_r587951296
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/etebase/default.nix b/pkgs/development/python-modules/etebase/default.nix
> @@ -1,56 +1,59 @@
> [...]
> +  ] ++ (with rustPlatform; [
> +    cargoSetupHook
> +    rust.cargo
> +    rust.rustc
> +  ]);
>  
> -  buildInputs = lib.optionals stdenv.isDarwin [ Security ];
> +  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ Security ];

Does this link to openssl and Security in darwin?
