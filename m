From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sourmash: init at 4.8.3
Date: Thu, 11 May 2023 20:58:42 +0000
Message-ID: <230596.rc1191683559@nixpkgs.nixlore.dev>
In-Reply-To: <230596.patch.e17a9b76d749@nixpkgs.nixlore.dev>
References: <230596@nixpkgs.nixlore.dev> <230596.patch.e17a9b76d749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230596#discussion_r1191683559
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sourmash/default.nix b/pkgs/development/python-modules/sourmash/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = with rustPlatform; [ cargoSetupHook maturinBuildHook ];
> +  propagatedBuildInputs = [ bitstring cachetools cffi deprecation matplotlib numpy scipy screed ];
> +
> +  pythonImportsCheck = [ "sourmash" ];
> +  nativeCheckInputs = [ pytestCheckHook ];
> +  checkInputs = [ hypothesis pytest-xdist pyyaml ];

```suggestion
  nativeCheckInputs = [
    hypothesis
    pytest-xdist
    pytestCheckHook
    pyyaml
  ];
```
