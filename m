From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: python3Packages.scipy: allow overriding BLAS
Date: Fri, 05 May 2023 17:41:11 +0000
Message-ID: <230131.rc1186352582@nixpkgs.nixlore.dev>
In-Reply-To: <230131.patch.28355c2c6fed@nixpkgs.nixlore.dev>
References: <230131@nixpkgs.nixlore.dev> <230131.patch.28355c2c6fed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230131#discussion_r1186352582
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

Apparently, `pip` now supports this as well: https://github.com/mesonbuild/meson-python/issues/415#issuecomment-1536532720

However, we should probably finish the `build` version first, and then move back to `pip`, because if we're to introduce `pipWheelFlags` we'll have to go through staging
