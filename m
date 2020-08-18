From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyspread: Correct dependencies and make wrapper
Date: Tue, 18 Aug 2020 17:11:55 +0000
Message-ID: <94537.rc472353452@nixpkgs.nixlore.dev>
In-Reply-To: <94537.patch.f64d98c7d63d@nixpkgs.nixlore.dev>
References: <94537@nixpkgs.nixlore.dev> <94537.patch.f64d98c7d63d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94537#discussion_r472353452
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyspread/default.nix b/pkgs/development/python-modules/pyspread/default.nix
> @@ -25,32 +18,46 @@ buildPythonPackage rec {
> [...]
> +  optionalPythonDependencies = [
> +    matplotlib
> +    pyenchant
> +  ];
> +
> +  pythonDependencies =
> +    requiredPythonDependencies 
> +    ++ optionalPythonDependencies;

Why include the optional dependencies? Typically we do not include optional dependencies; users can choose themselves whether to add them when composing an environment.
