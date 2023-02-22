From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.radian: init at 0.6.4 and provide radianWrapper
Date: Wed, 22 Feb 2023 03:25:08 +0000
Message-ID: <217517.rc1113787839@nixpkgs.nixlore.dev>
In-Reply-To: <217517.patch.e730867dc051@nixpkgs.nixlore.dev>
References: <217517@nixpkgs.nixlore.dev> <217517.patch.e730867dc051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217517#discussion_r1113787839
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/radian/default.nix b/pkgs/development/python-modules/radian/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  propagatedBuildInputs = [ lineedit prompt-toolkit pygments rchitect six ]
> +    ++ (with rPackages; [ reticulate askpass ]);
> +
> +  checkPhase = ''
> +    export HOME=$TMPDIR
> +    export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:${pkgs.R}/lib/R/lib
> +    pytest
> +  '';

```suggestion
  preCheck = ''
    export HOME=$TMPDIR
    export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:${pkgs.R}/lib/R/lib
  '';
```
