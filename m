From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: python3Packages.scipy: allow overriding BLAS
Date: Wed, 28 Jun 2023 08:48:52 +0000
Message-ID: <230131.rc1244899102@nixpkgs.nixlore.dev>
In-Reply-To: <230131.rc1186352582@nixpkgs.nixlore.dev>
References: <230131@nixpkgs.nixlore.dev> <230131.rc1186352582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230131#discussion_r1244899102
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -67,6 +95,15 @@ buildPythonPackage rec {
> [...]
> +  dontUsePipBuild = true;
> +  pypaBuildFlags = [
> +    # Skip sdist
> +    "--wheel"
> +
> +    "-Csetup-args=-Dblas=cblas"
> +    "-Csetup-args=-Dlapack=lapacke"
> +  ];

So, does `--cross-file` go into `mesonFlags` (`pipBuildFlags`) in addition to `-Dblas...`?
