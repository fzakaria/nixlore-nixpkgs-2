From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lightgbm: add GPU support
Date: Sun, 02 Apr 2023 00:02:16 +0000
Message-ID: <221775.rc1155215225@nixpkgs.nixlore.dev>
In-Reply-To: <221775.patch.5fbdef572082@nixpkgs.nixlore.dev>
References: <221775@nixpkgs.nixlore.dev> <221775.patch.5fbdef572082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221775#discussion_r1155215225
X-GitHub-Login: SuperSandro2000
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

```suggestion
  buildPhase = ''
    ${python.pythonForBuild.interpreter} setup.py bdist_wheel ${lib.optionalString gpuSupport "--gpu"
  '';
```
How about we convert this into a string? That looks way less scary and is already done twice in tree.
