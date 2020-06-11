From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piccata 1.0.1 -> 2.0.0
Date: Thu, 11 Jun 2020 00:47:43 +0000
Message-ID: <90105.rc438483113@nixpkgs.nixlore.dev>
In-Reply-To: <90105.patch.698c5d4aece2@nixpkgs.nixlore.dev>
References: <90105@nixpkgs.nixlore.dev> <90105.patch.698c5d4aece2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90105#discussion_r438483113
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/piccata/default.nix b/pkgs/development/python-modules/piccata/default.nix
> @@ -1,16 +1,21 @@
> -{ buildPythonPackage, fetchPypi, lib, ipaddress, isPy3k }:
> +{ buildPythonPackage, fetchFromGitHub, lib, ipaddress }:
>  
>  buildPythonPackage rec {
>    pname = "piccata";
> -  version = "1.0.1";
> -  disabled = isPy3k;
> +  version = "2.0.0";

actually, reading through the failures mores:
```suggestion
  version = "2.0.0";
  disabled = isPy27;
```
```
ilder for '/nix/store/1s8wmh5afdh89m3r6lxyy92jvi75xs6x-python2.7-piccata-2.0.0.drv' failed with exit code 1; last 10 log lines:
      from abc import ABC, abstractmethod
  ImportError: cannot import name ABC


  ----------------------------------------------------------------------
  Ran 1 test in 0.000s

  FAILED (errors=1)
  Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
  error: Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
```
