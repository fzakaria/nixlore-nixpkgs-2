From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.schwifty: init at 2022.6.0
Date: Thu, 09 Jun 2022 15:51:13 +0000
Message-ID: <177025.rc893685369@nixpkgs.nixlore.dev>
In-Reply-To: <177025.patch.04f20b929030@nixpkgs.nixlore.dev>
References: <177025@nixpkgs.nixlore.dev> <177025.patch.04f20b929030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177025#discussion_r893685369
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/schwifty/default.nix b/pkgs/development/python-modules/schwifty/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-MekF96K8IPjop5764Oq6ZcvKJOTc1Qg/gV5Dz2iacBk=";
> +  };
> +
> +  propagatedBuildInputs = [ iso3166 pycountry ];

The modules seems to have release-dependent [runtime requirements](https://github.com/mdomke/schwifty/blob/master/setup.cfg#L32-L33). E.g., 

```suggestion
  propagatedBuildInputs = [
    iso3166
    pycountry
  ] ++ lib.optionals (pythonOlder "3.8") [
    importlib-resources
  ] ++ lib.optionals (pythonOlder "3.7") [
    importlib-metadata
  ];
```
