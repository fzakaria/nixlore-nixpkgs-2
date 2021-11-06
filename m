From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pip-tools: fix build
Date: Sat, 06 Nov 2021 11:06:02 +0000
Message-ID: <144837.rc744112691@nixpkgs.nixlore.dev>
In-Reply-To: <144837.patch.580ad9782916@nixpkgs.nixlore.dev>
References: <144837@nixpkgs.nixlore.dev> <144837.patch.580ad9782916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144837#discussion_r744112691
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pip-tools/default.nix b/pkgs/development/python-modules/pip-tools/default.nix
> @@ -24,14 +21,23 @@ buildPythonPackage rec {
> [...]
> -    export HOME=$(mktemp -d) VIRTUAL_ENV=1
> -    py.test -m "not network"
> -  '';
> +  propagatedBuildInputs = [
> +    click
> +    pep517
> +    pip
> +    setuptools-scm

Looks like that `setuptools-scm` could be [moved to `nativeBuildInputs`](https://github.com/jazzband/pip-tools/blob/master/setup.cfg#L29).
