From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lightgbm: add GPU support
Date: Sun, 02 Apr 2023 10:07:59 +0000
Message-ID: <221775.rc1155280458@nixpkgs.nixlore.dev>
In-Reply-To: <221775.rc1142805801@nixpkgs.nixlore.dev>
References: <221775@nixpkgs.nixlore.dev> <221775.rc1142805801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221775#discussion_r1155280458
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

This is one example of a package that needs it. I'm not sure how many of the 83 packages that overrode the buildPhase like this one did it because of this limitation with buildPythonPackage. Either way, if there are no plans to add this option, overriding buildPhase the way it's done right now is the cleanest solution.
