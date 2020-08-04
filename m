From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.brother: init at 0.1.14
Date: Tue, 04 Aug 2020 19:47:27 +0000
Message-ID: <94568.rc465290462@nixpkgs.nixlore.dev>
In-Reply-To: <94568.patch.a364a3f8d01d@nixpkgs.nixlore.dev>
References: <94568@nixpkgs.nixlore.dev> <94568.patch.a364a3f8d01d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94568#discussion_r465290462
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-tornasync/default.nix b/pkgs/development/python-modules/pytest-tornasync/default.nix
> @@ -0,0 +1,37 @@
> +{ lib, buildPythonPackage, fetchFromGitHub
> +, pytest, tornado }:
> +
> +buildPythonPackage rec {
> +  pname = "pytest-tornasync";
> +  version = "0.6.0.post2";

```suggestion
  version = "0.6.0.post2";
  disabled = isPy27;
```
```
builder for '/nix/store/1qj7cyp9723msq2vl1lzq5wgwgm926ar-python2.7-pytest-tornasync-0.6.0.post2.drv' failed with exit code 1; last 10 log lines:
  unpacking sources
  unpacking source archive /nix/store/lzzb7w2hxgaji81yf3426308lca56awh-source
  source root is source
  setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tox.ini
  patching sources
  configuring
  no configure script, doing nothing
  building
  Executing setuptoolsBuildPhase
  pytest-tornasync requires Python 3.5 or newer
```
