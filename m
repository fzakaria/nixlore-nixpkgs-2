From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.phik: fix build
Date: Mon, 11 Oct 2021 13:31:13 +0000
Message-ID: <139396.rc726120886@nixpkgs.nixlore.dev>
In-Reply-To: <139396.patch.3fbb3a13c8db@nixpkgs.nixlore.dev>
References: <139396@nixpkgs.nixlore.dev> <139396.patch.3fbb3a13c8db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139396#discussion_r726120886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phik/default.nix b/pkgs/development/python-modules/phik/default.nix
> @@ -40,6 +41,15 @@ buildPythonPackage rec {
>      pandas
>      matplotlib
>      numba
> +    pybind11
> +  ];
> +
> +  # uses setuptools to drive build process
> +  dontUseCmakeConfigure = true;

This is only relevant because the repo contains a CMakeLists.txt at its root.
