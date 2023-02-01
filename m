From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.pytest-rerunfailures:_10.3_?= =?utf-8?q?=E2=86=92_11.0?=
Date: Wed, 01 Feb 2023 00:29:20 +0000
Message-ID: <213866.rc1092626297@nixpkgs.nixlore.dev>
In-Reply-To: <213866.patch.981e6981e184@nixpkgs.nixlore.dev>
References: <213866@nixpkgs.nixlore.dev> <213866.patch.981e6981e184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213866#discussion_r1092626297
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-rerunfailures/default.nix b/pkgs/development/python-modules/pytest-rerunfailures/default.nix
> @@ -2,13 +2,13 @@
>  
>  buildPythonPackage rec {
>    pname = "pytest-rerunfailures";
> -  version = "10.3";
> +  version = "11.0";

```suggestion
  version = "11.0";
  format = "pyproject";
```

Please set an explicit format, and while we're at it we can migrate to the pyproject build.

This might require `setuptools` in `nativeBuildInputs`, see https://github.com/pytest-dev/pytest-rerunfailures/blob/11.0/pyproject.toml#L3.
