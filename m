From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 11.0.0 -> 12.0.0
Date: Sun, 13 Jul 2025 11:23:55 +0000
Message-ID: <229356.rc2203355265@nixpkgs.nixlore.dev>
In-Reply-To: <229356.rc2197513606@nixpkgs.nixlore.dev>
References: <229356@nixpkgs.nixlore.dev> <229356.rc2197513606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229356#discussion_r2203355265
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

The tree-wide changes are now in PR #424782. Afterward, `python3Packages.pyarrow` will be the only Python package that still uses `pytestFlagsArray`. Since apache/arrow seems to be preparing for the 21.0.0 release, we could hopefully get rid of `pytestFlagsArray` from Nixpkgs soon.
