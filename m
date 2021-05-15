From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikitlearn: rename to scikit-learn
Date: Sat, 15 May 2021 08:07:09 +0000
Message-ID: <123017.rc632913630@nixpkgs.nixlore.dev>
In-Reply-To: <123017.patch.cd8f3e6c448c@nixpkgs.nixlore.dev>
References: <123017@nixpkgs.nixlore.dev> <123017.patch.cd8f3e6c448c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123017#discussion_r632913630
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
> @@ -524,10 +524,12 @@ with self; with super; {
> [...]
>    scandir = callPackage ../development/python-modules/scandir { };
>  
> -  scikitlearn = callPackage ../development/python-modules/scikitlearn/0.20.nix {
> +  scikit-learn = callPackage ../development/python-modules/scikit-learn/0.20.nix {
>      inherit (pkgs) gfortran glibcLocales;
>    };
>  
> +  scikitlearn = python.pkgs.scikit-learn;

```suggestion
  scikitlearn = self.scikit-learn;
```
