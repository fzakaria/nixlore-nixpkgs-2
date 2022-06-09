From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.schwifty: init at 2022.6.0
Date: Thu, 09 Jun 2022 15:51:18 +0000
Message-ID: <177025.rc893685456@nixpkgs.nixlore.dev>
In-Reply-To: <177025.patch.04f20b929030@nixpkgs.nixlore.dev>
References: <177025@nixpkgs.nixlore.dev> <177025.patch.04f20b929030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177025#discussion_r893685456
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/schwifty/default.nix b/pkgs/development/python-modules/schwifty/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-MekF96K8IPjop5764Oq6ZcvKJOTc1Qg/gV5Dz2iacBk=";
> +  };
> +
> +  propagatedBuildInputs = [ iso3166 pycountry ];
> +

The project seems to be using `pytest` to run the tests. `pythonImportsCheck` is an additional safe-guard.

```suggestion

  checkInputs = [
    pytestCheckHook
  ];

  pythonImportsCheck = [
    "schwifty"
  ];
```
