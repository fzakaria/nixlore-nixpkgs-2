From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.fastparquet: 0.5.0 -> 0.6.3
Date: Sun, 30 May 2021 07:53:29 +0000
Message-ID: <124862.rc642036868@nixpkgs.nixlore.dev>
In-Reply-To: <124862.patch.f76cf135cf94@nixpkgs.nixlore.dev>
References: <124862@nixpkgs.nixlore.dev> <124862.patch.f76cf135cf94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124862#discussion_r642036868
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cramjam/default.nix b/pkgs/development/python-modules/cramjam/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = ./Cargo.lock;
> +  };
> +
> +  nativeBuildInputs = with rustPlatform; [ cargoSetupHook maturinBuildHook ];
> +  buildInputs = lib.optional stdenv.isDarwin [ libiconv ];
> +  dontUseSetuptoolsBuild = true;

`format = "pyproject";` instead (this will become the new default)
