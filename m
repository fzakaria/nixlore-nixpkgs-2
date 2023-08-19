From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-test: use buildNpmPackage
Date: Sat, 19 Aug 2023 11:36:21 +0000
Message-ID: <250068.rc1299175485@nixpkgs.nixlore.dev>
In-Reply-To: <250068.patch.5a5401dc9529@nixpkgs.nixlore.dev>
References: <250068@nixpkgs.nixlore.dev> <250068.patch.5a5401dc9529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250068#discussion_r1299175485
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-test.nix b/pkgs/development/compilers/elm/packages/elm-test.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  npmDepsHash = "sha256-QljHVrmF6uBem9sW67CYduCro3BqF34EPGn1BtKqom0=";
> +
> +  postPatch = ''
> +    sed -i '/elm-tooling install/d' package.json
> +  '';
> +
> +  dontNpmBuild = true;

These will be likely common this we will need to do in elmPackages.
