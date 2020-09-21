From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Package.aionotify: init at 0.2.0
Date: Mon, 21 Sep 2020 18:16:54 +0000
Message-ID: <98406.rc492256414@nixpkgs.nixlore.dev>
In-Reply-To: <98406.patch.25837fb34528@nixpkgs.nixlore.dev>
References: <98406@nixpkgs.nixlore.dev> <98406.patch.25837fb34528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98406#discussion_r492256414
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aionotify/default.nix b/pkgs/development/python-modules/aionotify/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "01r5y76j889r1h83vgqgzzspjfr5m4q2gxpr6d2h65di1snh5dv4";
> +  };
> +
> +  disabled = pythonOlder "3.5";
> +
> +  checkInputs = [
> +    asynctest
> +  ];

looks like it's having a hard time import tests
```
builder for '/nix/store/fa62zfsxmv6c4yfjan169743mv9q58l8-python3.7-aionotify-0.2.0.drv' failed with exit code 1; last 10 log lines:
      module = __import__(module_name)
  ModuleNotFoundError: No module named 'tests'


  ----------------------------------------------------------------------
  Ran 1 test in 0.000s

  FAILED (errors=1)
  Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
  error: Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
```
may want to try `pytestCheckHook`

also, please include `pythonImportsCheck`

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.
