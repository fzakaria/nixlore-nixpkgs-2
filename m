From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.sentry-sdk: 1.25.0 -> 1.25.1
Date: Fri, 16 Jun 2023 08:15:10 +0000
Message-ID: <237299.rc1231935839@nixpkgs.nixlore.dev>
In-Reply-To: <237299.rc1230546394@nixpkgs.nixlore.dev>
References: <237299@nixpkgs.nixlore.dev> <237299.rc1230546394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237299#discussion_r1231935839
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
> @@ -256,9 +256,14 @@ buildPythonPackage rec {
>      "tests/pytest_tests/unit_tests/test_lib/test_filesystem.py"
>    ];
>  
> -  # Disable test that fails on darwin due to issue with python3Packages.psutil:
> -  # https://github.com/giampaolo/psutil/issues/1219
> -  disabledTests = lib.optionals stdenv.isDarwin [
> +  disabledTests = [
> +    # Time-sensitive, fails on Hydra on a regular base

Thanks, fixed.
