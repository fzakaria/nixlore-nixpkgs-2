From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamlib: support cross-compilation
Date: Thu, 07 Oct 2021 19:47:01 +0000
Message-ID: <140882.rc724482826@nixpkgs.nixlore.dev>
In-Reply-To: <140882.patch.e148619e37ec@nixpkgs.nixlore.dev>
References: <140882@nixpkgs.nixlore.dev> <140882.patch.e148619e37ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140882#discussion_r724482826
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hamlib/default.nix b/pkgs/development/libraries/hamlib/default.nix
> @@ -27,11 +28,14 @@ stdenv.mkDerivation rec {
> [...]
> +  depsBuildBuild = [ buildPackages.stdenv.cc ];
>    nativeBuildInputs = [
>      swig
>      pkg-config
>      libtool
> -  ];
> +    python3
> +  ] ++ lib.optionals pythonBindings [ python3 ]

python3 is duplicated here when pythonBindings is true which should be an eval error.
