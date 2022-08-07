From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinx-fortran: init at unstable-2022-03-02
Date: Sun, 07 Aug 2022 20:03:34 +0000
Message-ID: <181271.rc939716087@nixpkgs.nixlore.dev>
In-Reply-To: <181271.patch.10484091c916@nixpkgs.nixlore.dev>
References: <181271@nixpkgs.nixlore.dev> <181271.patch.10484091c916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181271#discussion_r939716087
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-fortran/default.nix b/pkgs/development/python-modules/sphinx-fortran/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "sphinxfortran" ];
> +
> +  # Tests are failing because reference files are not updated
> +  # checkInputs = [
> +  #   pytestCheckHook
> +  # ];

```suggestion
  # Tests are failing because reference files are not updated
  doCheck = false;

  checkInputs = [
    pytestCheckHook
  ];
```
Could we rather only disable the failing test?
