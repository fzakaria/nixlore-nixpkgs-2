From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.hepunits: init at 2.2.0
Date: Wed, 30 Mar 2022 15:39:03 +0000
Message-ID: <166299.rc838693650@nixpkgs.nixlore.dev>
In-Reply-To: <166299.rc837997402@nixpkgs.nixlore.dev>
References: <166299@nixpkgs.nixlore.dev> <166299.rc837997402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166299#discussion_r838693650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/particle/default.nix b/pkgs/development/python-modules/particle/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    deprecated
> +    hepunits
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +    pytest-benchmark
> +    pytest-cov

You want something like:

``` 
postPatch = ''
  substituteInPlace pyproject.toml \
    --replace '"--benchmark-disable", ' ""
'';
```
