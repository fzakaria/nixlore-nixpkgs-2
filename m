From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlrose: fix build
Date: Sat, 08 May 2021 17:12:09 +0000
Message-ID: <122207.rc628773822@nixpkgs.nixlore.dev>
In-Reply-To: <122207.patch.41e2941fc29d@nixpkgs.nixlore.dev>
References: <122207@nixpkgs.nixlore.dev> <122207.patch.41e2941fc29d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122207#discussion_r628773822
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlrose/default.nix b/pkgs/development/python-modules/mlrose/default.nix
> @@ -1,21 +1,38 @@
> [...]
>  
>    postPatch = ''
> -    sed -i 's,sklearn,scikit-learn,g' setup.py
> +    substituteInPlace setup.py --replace sklearn scikit-learn
>    '';
>  
> +  propagatedBuildInputs = [ scikitlearn ];
> +

do you mind adding a `pythonImportsCheck`?
