From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Wed, 29 Nov 2023 18:51:30 +0000
Message-ID: <259068.rc1409731673@nixpkgs.nixlore.dev>
In-Reply-To: <259068.patch.8cb8035e87d7@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev> <259068.patch.8cb8035e87d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#discussion_r1409731673
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -143,10 +144,18 @@ in buildPythonPackage rec {
> [...]
> -    hash = "sha256-xUj77yKz3IQ3gd/G32pI4OhL3LoN1zS7eFg0/0nZp5I=";
> +    hash = "sha256-01+uqHvPbQVXKLohGWfsCsZOjb7xmfjBKkTGUGMEdAI=";
>    };
>  
> -  patches = lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [
> +  prePatch = lib.optionalString cudaSupport ''
> +    rm cmake/Modules/FindCUDAToolkit.cmake
> +  '';

Actually, we already got a `postPatch`, why don't we move it over there (and do we ever need `prePatch` other than when `patches` fail to apply without some prep?)

@ConnorBaker?
