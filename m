From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pytest-helpers-namespace: add missing dependency
Date: Thu, 29 Apr 2021 23:26:05 +0000
Message-ID: <121122.rc623484891@nixpkgs.nixlore.dev>
In-Reply-To: <121122.patch.6aa9d635d47b@nixpkgs.nixlore.dev>
References: <121122@nixpkgs.nixlore.dev> <121122.patch.6aa9d635d47b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121122#discussion_r623484891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-declarative-requirements/default.nix b/pkgs/development/python-modules/setuptools-declarative-requirements/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  buildInputs = [ setuptools_scm ];
> +
> +  checkInputs = [ pypiserver pytestCheckHook virtualenv ];
> +
> +  # Tests use network
> +  doCheck = false;
> +

```suggestion
  buildInputs = [ setuptools-scm ];

  checkInputs = [ pypiserver pytestCheckHook virtualenv ];

  # Tests use network
  doCheck = false;
  
  pythonImportsCheck = [ "declarative_requirements" ];

```
