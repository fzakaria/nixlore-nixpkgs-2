From: "benxiao" <benxiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add fastai
Date: Mon, 13 Feb 2023 22:01:02 +0000
Message-ID: <215614.rc1105062539@nixpkgs.nixlore.dev>
In-Reply-To: <215614.rc1103667581@nixpkgs.nixlore.dev>
References: <215614@nixpkgs.nixlore.dev> <215614.rc1103667581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215614#discussion_r1105062539
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/execnb/default.nix b/pkgs/development/python-modules/execnb/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, ipython
> +, pythonOlder
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "execnb";
> +  version = "0.1.4";
> +  disabled = pythonOlder "3.6";

I tried to build fastai with format=pyproject, and it built, but it doesn't have pyproject.toml in repo. so I guess it must not read from the pyproject.toml, otherwise the build will break. I set all these packages to setuptools, as they don't have pyproject.toml. but even if a project has a pyproject.toml, the version of its dependencies are still dictated by nixpkgs not pyproject.toml. right?
