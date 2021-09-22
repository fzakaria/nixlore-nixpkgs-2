From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.Theano: don't reference nvidia_x11
Date: Wed, 22 Sep 2021 21:03:07 +0000
Message-ID: <138875.rc714309439@nixpkgs.nixlore.dev>
In-Reply-To: <138875.rc713892541@nixpkgs.nixlore.dev>
References: <138875@nixpkgs.nixlore.dev> <138875.rc713892541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138875#discussion_r714309439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Theano/default.nix b/pkgs/development/python-modules/Theano/default.nix
> @@ -81,7 +80,8 @@ in buildPythonPackage rec {
>  
>    # keep Nose around since running the tests by hand is possible from Python or bash
>    checkInputs = [ nose ];
> -  propagatedBuildInputs = [ numpy numpy.blas scipy six libgpuarray_ ];
> +  propagatedBuildInputs = [ numpy numpy.blas scipy six libgpuarray_ ]
> +    ++ lib.optionals cudaSupport [ setuptools ];

I think we can cheat a bit and always add it to prevent bugs in the future. setuptools is very common and it is easy to miss because pythonImportsCheck impurely has it in its environment which means we can't easily detect when it is missing.
