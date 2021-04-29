From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pytest-helpers-namespace: add missing dependency
Date: Thu, 29 Apr 2021 23:27:50 +0000
Message-ID: <121122.rc623486521@nixpkgs.nixlore.dev>
In-Reply-To: <121122.patch.15b116195d32@nixpkgs.nixlore.dev>
References: <121122@nixpkgs.nixlore.dev> <121122.patch.15b116195d32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121122#discussion_r623486521
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-helpers-namespace/default.nix b/pkgs/development/python-modules/pytest-helpers-namespace/default.nix
> @@ -1,30 +1,26 @@
> [...]
> -
> -  checkPhase = ''
> -    pytest
> -  '';
> -
> -  # The tests fail with newest pytest. They passed with pytest_3, which no longer exists
> -  doCheck = false;
> +  checkInputs = [ pytestCheckHook ];

```suggestion

  pythonImportsCheck = [ "pytest_helpers_namespace" ];

```
