From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-xvfb: 1.2.0 -> 2.0.0
Date: Wed, 24 Jun 2020 20:53:38 +0000
Message-ID: <91436.rc445165500@nixpkgs.nixlore.dev>
In-Reply-To: <91436.patch.09467c5853c5@nixpkgs.nixlore.dev>
References: <91436@nixpkgs.nixlore.dev> <91436.patch.09467c5853c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91436#discussion_r445165500
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-xvfb/default.nix b/pkgs/development/python-modules/pytest-xvfb/default.nix
> @@ -7,11 +7,11 @@
>  
>  buildPythonPackage rec {
>    pname = "pytest-xvfb";
> -  version = "1.2.0";
> +  version = "2.0.0";

```suggestion
  version = "2.0.0";
  disabled = isPy27;
```

```
builder for '/nix/store/jfk1kd9xj5501rml824x207v7q7wv9hr-python2.7-pytest-xvfb-2.0.0.drv' failed with exit code 1; last 10 log lines:
  adding 'pytest_xvfb-2.0.0.dist-info/top_level.txt'
  adding 'pytest_xvfb-2.0.0.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/pytest-xvfb-2.0.0/dist /build/pytest-xvfb-2.0.0
  DEPRECATION: Python 2.7 reached the end of its life on January 1st, 2020. Please upgrade your Python as Python 2.7 is no longer maintained. pip 21.0 will drop support for Python 2.7 in January 2021. More details about Python 2 support in pip, can be found at https://pip.pypa.io/en/latest/development/release-process/#python-2-support
  Processing ./pytest_xvfb-2.0.0-py2-none-any.whl
  ERROR: Package 'pytest-xvfb' requires a different Python: 2.7.18 not in '>=3.5'
```
