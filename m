From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 11.0.0 -> 12.0.0
Date: Thu, 10 Jul 2025 18:01:45 +0000
Message-ID: <229356.rc2198362760@nixpkgs.nixlore.dev>
In-Reply-To: <229356.rc2197513606@nixpkgs.nixlore.dev>
References: <229356@nixpkgs.nixlore.dev> <229356.rc2197513606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229356#discussion_r2198362760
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

Thank you! I'm in the middle of a tree-wide manual conversion to deprecate `pytestFlagsArray`, and I guess I'll leave it as-is for now.

As for the change I'm making, each paths/tests passed to `--deselect=`, `--ignore=` or `--ignore-glob=` should be placed under `disabledTestPaths`. If we wish to whitelist the paths to discover tests, the paths should be placed under `enabledTestPaths`. Other files not belong to `<enabled|disabled><TestPaths|TestMarks|Tests>` should go to `pytestFlags` See the [pytestCheckHook documentation in Nixpkgs Reference Manual](https://nixos.org/manual/nixpkgs/stable/#using-pytestcheckhook) for detail.
