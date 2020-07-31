From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cot: init at 2.2.1
Date: Fri, 31 Jul 2020 23:17:12 +0000
Message-ID: <94179.rc463883336@nixpkgs.nixlore.dev>
In-Reply-To: <94179.rc462816204@nixpkgs.nixlore.dev>
References: <94179@nixpkgs.nixlore.dev> <94179.rc462816204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94179#discussion_r463883336
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cot/default.nix b/pkgs/development/python-modules/cot/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  checkInputs = [ mock pytest ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    # ignore files containing failing tests
> +    pytest \
> +      --ignore=COT/commands/tests/test_add_disk.py \

Yeah, many of the tests seem to use `ovftool`, and others seem to require network connectivity.
At some point, I would like to get `ovftool` added to nixpkgs, anyway, but for now, this is the list I have for `disabledTests`:
``` nix
  disabledTests = [
    "HelperGenericTest"
    "TestCOTAddDisk"
    "TestCOTAddFile"
    "TestCOTEditHardware"
    "TestCOTEditProduct"
    "TestCOTEditProperties"
    "TestCOTInjectConfig"
    "TestISO"
    "TestOVFAPI"
    "TestQCOW2"
    "TestRAW"
    "TestVMDKConversion"
  ];
```

```
=============== 367 passed, 210 deselected, 3 warnings in 5.61s ================
```
