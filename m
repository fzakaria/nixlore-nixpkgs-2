From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zha-quirks: remove conftest as a checkInput
Date: Tue, 12 Jan 2021 16:06:43 +0000
Message-ID: <108846.rc555889683@nixpkgs.nixlore.dev>
In-Reply-To: <108846.rc554444929@nixpkgs.nixlore.dev>
References: <108846@nixpkgs.nixlore.dev> <108846.rc554444929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108846#discussion_r555889683
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zha-quirks/default.nix b/pkgs/development/python-modules/zha-quirks/default.nix
> @@ -20,7 +19,7 @@ buildPythonPackage rec {
>    };
>  
>    propagatedBuildInputs = [ aiohttp zigpy ];
> -  checkInputs = [ pytestCheckHook conftest asynctest ];
> +  checkInputs = [ pytestCheckHook asynctest ];

Tried it but it errored out:
```
ImportError while loading conftest '/build/source/tests/conftest.py'.
tests/conftest.py:3: in <module>
    from asynctest import CoroutineMock
E   ModuleNotFoundError: No module named 'asynctest'
```
I also tried keeping both `asynctest` and `pytest-asyncio` but that shows the original warning outputs

If we can find the fix quickly I don't mind changing this PR to fix the `checkInputs` but the main reason I made this PR is to remove `conftest` as a dependencies
