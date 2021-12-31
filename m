From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorboardx: fix build
Date: Fri, 31 Dec 2021 19:52:04 +0000
Message-ID: <152974.rc777050200@nixpkgs.nixlore.dev>
In-Reply-To: <152974.patch.df9e925dd333@nixpkgs.nixlore.dev>
References: <152974@nixpkgs.nixlore.dev> <152974.patch.df9e925dd333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152974#discussion_r777050200
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorboardx/default.nix b/pkgs/development/python-modules/tensorboardx/default.nix
> @@ -63,6 +63,8 @@ buildPythonPackage rec {
>    disabledTestPaths = [
>      # we are not interested in linting errors
>      "tests/test_lint.py"
> +    # breaks with `RuntimeError: cannot schedule new futures after interpreter shutdown`

We should link to an upstream issue for this, or create one if it has not already been reported.
