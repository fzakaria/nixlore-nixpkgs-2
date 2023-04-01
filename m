From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lightgbm: add GPU support
Date: Sat, 01 Apr 2023 22:49:45 +0000
Message-ID: <221775.rc1155192888@nixpkgs.nixlore.dev>
In-Reply-To: <221775.rc1142805801@nixpkgs.nixlore.dev>
References: <221775@nixpkgs.nixlore.dev> <221775.rc1142805801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221775#discussion_r1155192888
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

As mentioned in the comment about the package variants, there will be multiple combinations of flags for different versions of the package. Patching the code will get very messy very fast. Besides, any changes to buildPythonPackage significant enough to break this would probably break other packages too. There are 83 packages in nixpkgs that directly invoke setup.py
```
[illustris@desktop:~/src/nixpkgs]$ grep -rIn python.pythonForBuild.interpreter | wc -l
83
```

A cleaner solution to this problem is to add another option, maybe `setupPyBdistFlags`, to add flags to bdist_wheel. But I'll leave that to maintainers of the broader python ecosystem such as yourself.
