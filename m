From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pjsip: add pythonSupport option
Date: Sat, 11 Feb 2023 15:25:32 +0000
Message-ID: <214011.rc1103645208@nixpkgs.nixlore.dev>
In-Reply-To: <214011.patch.c2a0dc782d50@nixpkgs.nixlore.dev>
References: <214011@nixpkgs.nixlore.dev> <214011.patch.c2a0dc782d50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214011#discussion_r1103645208
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/pjsip/default.nix b/pkgs/applications/networking/pjsip/default.nix
> @@ -33,19 +36,36 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  nativeBuildInputs =
> +    lib.optional pythonSupport [ swig ];
> +
>    buildInputs = [ openssl libsamplerate ]
> +    ++ lib.optional pythonSupport python3

This needs to be in `nativeBuildInputs` otherwise the `pkgsCross.aarch64-multiplatform` variant fails when the `setup.py ...` calls are made.

Otherwise `nixpkgs-review` is happy, nixos x86_64. `python3Packages.pjsua2` is importable as a python module.
