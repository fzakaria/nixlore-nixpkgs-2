From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pipx: init at 0.15.5.0
Date: Mon, 24 Aug 2020 18:28:09 +0000
Message-ID: <96151.rc475812663@nixpkgs.nixlore.dev>
In-Reply-To: <96151.patch.1a173275016b@nixpkgs.nixlore.dev>
References: <96151@nixpkgs.nixlore.dev> <96151.patch.1a173275016b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96151#discussion_r475812663
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pipx/default.nix b/pkgs/development/python-modules/pipx/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +, argcomplete
> +, packaging
> +, pytest
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pipx";
> +  version = "0.15.5.0";

```suggestion
  version = "0.15.5.0";
  disabled = pythonOlder "3.6";
```
```
builder for '/nix/store/46jv6vskfkpq35rvpjxpy7m5x5rm7yr5-python2.7-pipx-0.15.5.0.drv' failed with exit code 1; last 10 log lines:
  unpacking sources
  unpacking source archive /nix/store/s6vn5lgkynrhi56f1n01mhd07qg6nrji-source
  source root is source
  setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/test_upgrade_all.py
  patching sources
  configuring
  no configure script, doing nothing
  building
  Executing setuptoolsBuildPhase
  Python 3.6 or later is required. See https://github.com/pipxproject/pipx for installation instructions.
```
