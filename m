From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildRustPackage: factor out setting up cargoBuildHook, add maturinBuildHook
Date: Thu, 11 Feb 2021 19:34:55 +0000
Message-ID: <112804.rc574773192@nixpkgs.nixlore.dev>
In-Reply-To: <112804.patch.73bf3bdd8933@nixpkgs.nixlore.dev>
References: <112804@nixpkgs.nixlore.dev> <112804.patch.73bf3bdd8933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112804#discussion_r574773192
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wasmer/default.nix b/pkgs/development/python-modules/wasmer/default.nix
> @@ -1,63 +1,32 @@
> [...]
> +    name = "${pname}-${version}";
> +    hash = "sha256-txOOia1C4W+nsXuXp4EytEn82CFfSmiOYwRLC4WPImc=";
>    };
>  
> -in
> -buildPythonPackage rec {
> -  inherit pname version;
> +  nativeBuildInputs = with rustPlatform; [ cargoSetupHook maturinBuildHook ];

`format = "pyproject";` is missing
