From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 11.0.0 -> 12.0.0
Date: Thu, 10 Jul 2025 11:55:11 +0000
Message-ID: <229356.rc2197513606@nixpkgs.nixlore.dev>
In-Reply-To: <229356.patch.6dc70934843d@nixpkgs.nixlore.dev>
References: <229356@nixpkgs.nixlore.dev> <229356.patch.6dc70934843d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229356#discussion_r2197513606
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
> @@ -106,6 +97,9 @@ buildPythonPackage rec {
>    '';
>  
>    pytestFlagsArray = [
> +    # A couple of tests are missing fixture imports, luckily pytest offers a
> +    # clean solution.
> +    "--fixtures pyarrow/tests/conftest.py"

The `--fixtures` flag take no argument option, but only set `showfixtures` variable as `True`.

https://github.com/pytest-dev/pytest/blob/1d7d63555e431d4562bcacbdc97038b0613d20ba/src/_pytest/fixtures.py#L1448-L1456

`pytest --fixtures pyarrow/tests/conftest.py` is essentially equivalent to `pytest pyarrow/tests/conftest.py --fixtures`, which will only collect and run tests inside `pyarrow/tests/conftest.py`. This seems contradicting to the `--deselect` flags below.

@tobim Is that what you intend to do with this line?
