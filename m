From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poetry: fix build and update from 1.0.5 -> 1.0.9
Date: Sun, 21 Jun 2020 15:12:08 +0000
Message-ID: <91222.rc443229115@nixpkgs.nixlore.dev>
In-Reply-To: <91222.patch.5bbb44f50c4c@nixpkgs.nixlore.dev>
References: <91222@nixpkgs.nixlore.dev> <91222.patch.5bbb44f50c4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91222#discussion_r443229115
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crashtest/default.nix b/pkgs/development/python-modules/crashtest/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, fetchPypi, pytest }:
> +
> +buildPythonPackage rec {
> +  pname = "crashtest";
> +  version = "0.3.0";

```suggestion
  version = "0.3.0";
  disabled = isPy27;
```
```
builder for '/nix/store/6c8w8sl3fm4cnlkyd07mk23pix203rrk-python2.7-crashtest-0.3.0.drv' failed with exit code 1; last 10 log lines:
  adding 'crashtest-0.3.0.dist-info/top_level.txt'
  adding 'crashtest-0.3.0.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/crashtest-0.3.0/dist /build/crashtest-0.3.0
  DEPRECATION: Python 2.7 reached the end of its life on January 1st, 2020. Please upgrade your Python as Python 2.7 is no longer maintained. pip 21.0 will drop support for Python 2.7 in January 2021. More details about Python 2 support in pip, can be found at https://pip.pypa.io/en/latest/development/release-process/#python-2-support
  Processing ./crashtest-0.3.0-py2-none-any.whl
  ERROR: Package 'crashtest' requires a different Python: 2.7.18 not in '>=3.6,<4.0'
```
