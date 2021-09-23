From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.Theano: don't reference nvidia_x11
Date: Thu, 23 Sep 2021 06:26:44 +0000
Message-ID: <138875.rc714501984@nixpkgs.nixlore.dev>
In-Reply-To: <138875.patch.63391899a35d@nixpkgs.nixlore.dev>
References: <138875@nixpkgs.nixlore.dev> <138875.patch.63391899a35d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138875#discussion_r714501984
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Theano/default.nix b/pkgs/development/python-modules/Theano/default.nix
> @@ -81,7 +77,8 @@ in buildPythonPackage rec {
>  
>    # keep Nose around since running the tests by hand is possible from Python or bash
>    checkInputs = [ nose ];
> -  propagatedBuildInputs = [ numpy numpy.blas scipy six libgpuarray_ ];
> +  # setuptools needed for cuda support
> +  propagatedBuildInputs = [ numpy numpy.blas scipy setuptools six libgpuarray_ ];

this is getting a bit long
```suggestion
  propagatedBuildInputs = [
    numpy 
    ...
  ];
```
