From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.testfixtures: fix build (ignore failing tests)
Date: Sat, 04 Jul 2020 03:06:29 +0000
Message-ID: <91964.rc449732911@nixpkgs.nixlore.dev>
In-Reply-To: <91964.patch.75f8b1c03b26@nixpkgs.nixlore.dev>
References: <91964@nixpkgs.nixlore.dev> <91964.patch.75f8b1c03b26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91964#discussion_r449732911
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/testfixtures/default.nix b/pkgs/development/python-modules/testfixtures/default.nix
> @@ -15,12 +15,16 @@ buildPythonPackage rec {
>    doCheck = !isPy27;
>    checkPhase = ''
>      # django is too much hasle to setup at the moment
> -    pytest -W ignore::DeprecationWarning --ignore=testfixtures/tests/test_django testfixtures/tests
> +    pytest -W ignore::DeprecationWarning \
> +      --ignore=testfixtures/tests/test_django \
> +      -k 'not (test_log_then_patch or test_our_wrap_dealing_with_mock_patch or test_patch_with_dict)' \

all tests are prefixed with `test_`, so it doesn't make them any more unique
```suggestion
      -k 'not (log_then_patch or our_wrap_dealing_with_mock_patch or patch_with_dict)' \
```
