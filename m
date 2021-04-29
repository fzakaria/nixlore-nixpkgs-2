From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pytest-helpers-namespace: add missing dependency
Date: Thu, 29 Apr 2021 23:28:27 +0000
Message-ID: <121122.rc623486964@nixpkgs.nixlore.dev>
In-Reply-To: <121122.patch.309dc32405bf@nixpkgs.nixlore.dev>
References: <121122@nixpkgs.nixlore.dev> <121122.patch.309dc32405bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121122#discussion_r623486964
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypiserver/default.nix b/pkgs/development/python-modules/pypiserver/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  checkInputs = [ passlib pytestCheckHook twine webtest ];
> +
> +  # These tests try to use the network
> +  disabledTests =
> +    [ "test_pipInstall_openOk" "test_pipInstall_authedOk" "test_hash_algos" ];
> +

```suggestion

  pythonImportsCheck = [ "pypiserver" ];

```
