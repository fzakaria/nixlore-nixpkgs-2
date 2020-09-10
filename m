From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.graspy: 0.2.0 -> 0.3.0; unbreak tests
Date: Thu, 10 Sep 2020 23:32:41 +0000
Message-ID: <97695.rc486689283@nixpkgs.nixlore.dev>
In-Reply-To: <97695.patch.71498b17d4da@nixpkgs.nixlore.dev>
References: <97695@nixpkgs.nixlore.dev> <97695.patch.71498b17d4da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97695#discussion_r486689283
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graspy/default.nix b/pkgs/development/python-modules/graspy/default.nix
> @@ -34,12 +36,11 @@ buildPythonPackage rec {
>      seaborn
>    ];
>  
> -  checkInputs = [ pytest pytestcov ];
> +  checkInputs = [ pytestCheckHook pytestcov ];
>  
>    checkPhase = ''
>      runHook preCheck

since you used pytestCheckHook, you can replace the current checkPhase
```suggestion
  pytestFlagsArray = [ "tests" "--ignore=docs" ];
  disabledTests = [ "gridplot_outputs" ];
```
