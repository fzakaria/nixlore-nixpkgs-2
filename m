From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pip-tools: 6.0.1 -> 6.1.0
Date: Fri, 07 May 2021 22:38:12 +0000
Message-ID: <122120.rc628583884@nixpkgs.nixlore.dev>
In-Reply-To: <122120.rc628572491@nixpkgs.nixlore.dev>
References: <122120@nixpkgs.nixlore.dev> <122120.rc628572491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122120#discussion_r628583884
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pip-tools/default.nix b/pkgs/development/python-modules/pip-tools/default.nix
> @@ -1,45 +1,36 @@
> [...]
> -  ];
> +  checkInputs = [ pytest git glibcLocales mock pytest-xdist ];
> +  propagatedBuildInputs = [ pip click setuptools-scm pep517 ];
>  
>    checkPhase = ''
>      export HOME=$(mktemp -d) VIRTUAL_ENV=1
> -    py.test -k "${disabledTests}"
> +    py.test -m "not network"

They usually can't be run from the sandbox.
