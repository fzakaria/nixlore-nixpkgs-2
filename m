From: "jedbrown" <jedbrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] petsc: refactor using mpi and p4est
Date: Tue, 06 Jul 2021 15:17:30 +0000
Message-ID: <128856.rc664651586@nixpkgs.nixlore.dev>
In-Reply-To: <128856.rc664636384@nixpkgs.nixlore.dev>
References: <128856@nixpkgs.nixlore.dev> <128856.rc664636384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128856#discussion_r664651586
X-GitHub-Login: jedbrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/petsc/default.nix b/pkgs/development/libraries/science/math/petsc/default.nix
> @@ -1,4 +1,20 @@
> -{ lib, stdenv , darwin , fetchurl , blas , gfortran , lapack , python }:
> +{ lib
> +, stdenv
> +, fetchurl
> +, darwin
> +, gfortran
> +, python

Yeah, we left it that way because the scripts work in both Python2 and Python3, and some ancient HPC systems with large user bases still have Python2. `python` is Python3 on some systems (since ~2011 on Arch).
