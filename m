From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make named fenics lib
Date: Sun, 07 Feb 2021 06:13:47 +0000
Message-ID: <112262.rc571554118@nixpkgs.nixlore.dev>
In-Reply-To: <112262.patch.64f0f993e2d2@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev> <112262.patch.64f0f993e2d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262#discussion_r571554118
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fenics/default.nix b/pkgs/development/python-modules/fenics/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  nativeBuildInputs = [
> +    pybind11
> +    cmake
> +  ];
> +
> +  dontUseCmakeConfigure = true;
> +  preConfigure = ''
> +    export CMAKE_PREFIX_PATH=${pybind11}/share/cmake/pybind11:$CMAKE_PREFIX_PATH

Can we use cmakeFlags for this?
