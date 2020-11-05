From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.setuptools-rust: 0.11.3 -> 0.11.4
Date: Thu, 05 Nov 2020 22:49:05 +0000
Message-ID: <102960.rc518417365@nixpkgs.nixlore.dev>
In-Reply-To: <102960.patch.4642e0040d6d@nixpkgs.nixlore.dev>
References: <102960@nixpkgs.nixlore.dev> <102960.patch.4642e0040d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102960#discussion_r518417365
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-rust/default.nix b/pkgs/development/python-modules/setuptools-rust/default.nix
> @@ -9,11 +9,11 @@
>  
>  buildPythonPackage rec {
>    pname = "setuptools-rust";
> -  version = "0.11.3";
> +  version = "0.11.4";

```suggestion
  version = "0.11.4";
  disabled = isPy27;
```
```
builder for '/nix/store/j450q8zgb4psrc3mgszzzf1zka16y5x9-python2.7-setuptools-rust-0.11.4.drv' failed with exit code 1; last 10 log lines:
  File "/build/setuptools-rust-0.11.4/setuptools_rust/tomlgen.py", line 191
    yield dep, toml.loads(f"{dep} = {options}")[dep]
                                               ^
  SyntaxError: invalid syntax


  ----------------------------------------------------------------------
  Ran 1 test in 0.000s

  FAILED (errors=1)
  Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
  error: Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
```
