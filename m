From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: python3Packages.scipy: allow overriding BLAS
Date: Wed, 10 May 2023 09:40:52 +0000
Message-ID: <230131.rc1189645778@nixpkgs.nixlore.dev>
In-Reply-To: <230131.rc1186352582@nixpkgs.nixlore.dev>
References: <230131@nixpkgs.nixlore.dev> <230131.rc1186352582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230131#discussion_r1189645778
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

@FRidh OK, new plan then:

- drop `-m build` (because there's no need for it),
- introduce `pipWheelFlags`,
- expose `setupHook` in `python3Packages.meson-python`, so that including `meson-python` in `nativeBuildInputs` is sufficient to build meson-python-backed packages
- `meson-python.setupHook` looks at the same variables as `meson`, e.g. `mesonFlags`
- `meson-python.setupHook` prepends `mesonFlags` with `-Csetup-args=` and extends `pipBuildFlags` with them

Does that sound OK? I fear this is too much indirection and could be fragile
