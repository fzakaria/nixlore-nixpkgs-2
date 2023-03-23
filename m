From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lightgbm: add GPU support
Date: Thu, 23 Mar 2023 07:20:04 +0000
Message-ID: <221775.rc1145774451@nixpkgs.nixlore.dev>
In-Reply-To: <221775.rc1142805801@nixpkgs.nixlore.dev>
References: <221775@nixpkgs.nixlore.dev> <221775.rc1142805801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221775#discussion_r1145774451
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lightgbm/default.nix b/pkgs/development/python-modules/lightgbm/default.nix
> @@ -28,16 +34,25 @@ buildPythonPackage rec {
> [...]
>      scipy
>      scikit-learn
>    ];
>  
> +  buildPhase = concatStringsSep " " ([
> +    python.pythonForBuild.interpreter
> +    "setup.py bdist_wheel"
> +  ] ++ optionals gpuSupport ["--gpu"]);

Already tried those. None of them allow you to pass `--gpu` as a flag at the end.
For example, adding `setupPyBuildFlags = optionals gpuSupport [ "--gpu" ];` will lead to this command getting run in the build phase:
```
python3.10 nix_run_setup build_ext --gpu bdist_wheel
```
This throws `error: option --gpu not recognized`

From https://github.com/NixOS/nixpkgs/blob/8dc1ebbfa66faa822140c07dc7b146f810e67109/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh#L20 it doesn't look like there is any way to pass the flag after bdist_wheel.
