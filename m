From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.Pyro4: disable on Python >= 3.11
Date: Tue, 24 Jan 2023 16:26:25 +0000
Message-ID: <212433.rc1085576149@nixpkgs.nixlore.dev>
In-Reply-To: <212433.rc1085531237@nixpkgs.nixlore.dev>
References: <212433@nixpkgs.nixlore.dev> <212433.rc1085531237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212433#discussion_r1085576149
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyro4/default.nix b/pkgs/development/python-modules/pyro4/default.nix
> @@ -1,20 +1,22 @@
> [...]
>    pname = "pyro4";
>    version = "4.82";
>    format = "setuptools";
>  
> -  disabled = isPy27;
> +  # No support Python >= 3.11
> +  # https://github.com/irmen/Pyro4/issues/246
> +  disabled = pythonAtLeast "3.11";

Tests are failing with Python 3.11

```bash
error: builder for '/nix/store/1s257c409ja63b4blalpg9zrcmh1c6w8-python3.11-pyro4-4.82.drv' failed with exit code 1;
       last 10 log lines:
       > FAILED tests/PyroTests/test_serialize.py::SerializeTests_json::testCustomClassFail - AssertionError: error expected, shouldn't deserialize unknown class
       > FAILED tests/PyroTests/test_serialize.py::SerializeTests_json::testCustomClassOk - AssertionError: must fail
       > FAILED tests/PyroTests/test_serialize.py::SerializeTests_marshal::testCustomClassFail - AssertionError: error expected, shouldn't deserialize unknown class
       > FAILED tests/PyroTests/test_serialize.py::SerializeTests_marshal::testCustomClassOk - AssertionError: must fail
       > FAILED tests/PyroTests/test_serialize.py::SerializeTests_msgpack::testCustomClassFail - AssertionError: error expected, shouldn't deserialize unknown class
       > FAILED tests/PyroTests/test_serialize.py::SerializeTests_msgpack::testCustomClassOk - AssertionError: must fail
       > FAILED tests/PyroTests/test_serialize.py::GenericTests::testCustomDictClass - KeyError: '__class__'
       > FAILED tests/PyroTests/test_serialize.py::GenericTests::testDictClassFail - KeyError: '__class__'
       > = 8 failed, 593 passed, 20 skipped, 8 deselected, 860 warnings in 81.15s (0:01:21) =
```

Edit: see also https://hydra.nixos.org/build/205548218
