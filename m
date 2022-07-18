From: "larsr" <larsr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torpy: init at 1.1.6
Date: Mon, 18 Jul 2022 18:38:33 +0000
Message-ID: <180229.rc923700827@nixpkgs.nixlore.dev>
In-Reply-To: <180229.rc922749946@nixpkgs.nixlore.dev>
References: <180229@nixpkgs.nixlore.dev> <180229.rc922749946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180229#discussion_r923700827
X-GitHub-Login: larsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torpy/default.nix b/pkgs/development/python-modules/torpy/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = "torpy";
> +    rev = "v${version}";
> +    sha256 = "sha256-Ni7GcpkxzAMtP4wBOFsi4KnxK+nC0XCZR/2Z/eS/C+w=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    cryptography
> +    pytest

When I do the suggested change I get a build error
```
tests.unittest.test_hiddenservice (unittest.loader._FailedTest) ... ERROR
tests.unittest.test_parsers (unittest.loader._FailedTest) ... ERROR

======================================================================
ERROR: test_consensus (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: test_consensus
Traceback (most recent call last):
  File "/nix/store/h708i6480kns43mmky00vkiqdnc1lyhk-python3-3.9.13/lib/python3.9/unittest/loader.py", line 154, in loadTestsFromName
    module = __import__(module_name)
  File "/private/tmp/nix-build-python3.9-torpy-v1.1.6.drv-0/source/tests/unittest/test_consensus.py", line 1, in <module>
    import pytest
ModuleNotFoundError: No module named 'pytest'
```
