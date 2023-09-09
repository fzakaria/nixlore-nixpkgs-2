From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.buildPythonPackage: introduce pyproject option
Date: Sat, 09 Sep 2023 15:26:06 +0000
Message-ID: <254136.rc1320590703@nixpkgs.nixlore.dev>
In-Reply-To: <254136.patch.39c64e232328@nixpkgs.nixlore.dev>
References: <254136@nixpkgs.nixlore.dev> <254136.patch.39c64e232328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254136#discussion_r1320590703
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -167,12 +167,15 @@ following are specific to `buildPythonPackage`:
> [...]
> -  `"setuptools"` is for when the source has a `setup.py` and `setuptools` is
> -  used to build a wheel, `flit`, in case `flit` should be used to build a wheel,
> -  and `wheel` in case a wheel is provided. Use `other` when a custom
> -  `buildPhase` and/or `installPhase` is needed.
> +* `pyproject`: Whether the pyproject format should be used. When set to `true`,
> +  `pypaBuildHook` will be used, and you can add the required build dependencies
> +  from `build-system.requires` to `nativeBuildInputs`. Note that the pyproject
> +  format falls back to using `setuptools`, so you can use `pyproject = true`

How? `setuptools` is not supposed to be available by default.
