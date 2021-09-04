From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nimpackages / buildNimPackage
Date: Sat, 04 Sep 2021 09:59:50 +0000
Message-ID: <136489.rc702264513@nixpkgs.nixlore.dev>
In-Reply-To: <136489.patch.45398d7b54d5@nixpkgs.nixlore.dev>
References: <136489@nixpkgs.nixlore.dev> <136489.patch.45398d7b54d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136489#discussion_r702264513
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/nim-packages/build-nim-package/default.nix b/pkgs/development/nim-packages/build-nim-package/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    '';
> +  };
> +
> +in { nativeBuildInputs ? [ ], configurePhase ? null, buildPhase ? null
> +, checkPhase ? null, installPhase ? null, meta ? { }, ... }@attrs:
> +
> +stdenv.mkDerivation (attrs // {
> +  nativeBuildInputs = [ nim nim_builder ] ++ nativeBuildInputs;

maybe you can set strictDeps to true by default like buildPythonPackage and buildRustPackage do by default (at least)
