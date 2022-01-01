From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorboardx: fix build
Date: Sat, 01 Jan 2022 09:12:21 +0000
Message-ID: <152974.rc777095098@nixpkgs.nixlore.dev>
In-Reply-To: <152974.rc777050200@nixpkgs.nixlore.dev>
References: <152974@nixpkgs.nixlore.dev> <152974.rc777050200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152974#discussion_r777095098
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorboardx/default.nix b/pkgs/development/python-modules/tensorboardx/default.nix
> @@ -63,6 +63,8 @@ buildPythonPackage rec {
>    disabledTestPaths = [
>      # we are not interested in linting errors
>      "tests/test_lint.py"
> +    # breaks with `RuntimeError: cannot schedule new futures after interpreter shutdown`

Created https://github.com/lanpa/tensorboardX/issues/652 and linked here.
