From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.geometric: init at 0.9.7.2
Date: Thu, 03 Feb 2022 09:39:54 +0000
Message-ID: <157841.rc798379896@nixpkgs.nixlore.dev>
In-Reply-To: <157841.rc797699337@nixpkgs.nixlore.dev>
References: <157841@nixpkgs.nixlore.dev> <157841.rc797699337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157841#discussion_r798379896
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geometric/default.nix b/pkgs/development/python-modules/geometric/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    networkx
> +    numpy
> +    scipy
> +    six
> +    pytest-cov
> +  ];
> +
> +  checkInputs = [

For example geometric tries to access `geometric/data/water5.xyz`, which does actually not exist. Comparing the tarball from PyPi https://pypi.org/project/geometric/#files and Geometric's GitHub https://github.com/leeping/geomeTRIC/releases/tag/0.9.7.2 actually shows that some files are missing.  With the GitHub sources it actually works.

```
  src = fetchFromGitHub {
    owner = "leeping";
    repo = "geomeTRIC";
    rev = version;
    hash = "sha256-QFpfY6tWqcda6AJT17YBEuwu/4DYPbIMJU1c9/gHjaA=";
  };

  checkInputs = [ pytestCheckHook ];
```
