From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: python3Packages.scipy: allow overriding BLAS
Date: Fri, 05 May 2023 15:29:25 +0000
Message-ID: <230131.rc1186231917@nixpkgs.nixlore.dev>
In-Reply-To: <230131.rc1186215608@nixpkgs.nixlore.dev>
References: <230131@nixpkgs.nixlore.dev> <230131.rc1186215608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230131#discussion_r1186231917
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -82,7 +90,17 @@ buildPythonPackage rec {
> [...]
> +    # Consider restoring build-time dependency check later
> +    "--skip-dependency-check"
> +
> +    # Skip sdist
> +    "--wheel"
> +
> +    "-Csetup-args=-Dblas=cblas"
> +    "-Csetup-args=-Dlapack=lapacke"

I'm concerned whether using these `cblas.pc` and `lapacke.pc` allows for static linkage
