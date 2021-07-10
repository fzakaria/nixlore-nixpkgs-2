From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ratelim: init at 0.1.6
Date: Sat, 10 Jul 2021 13:11:50 +0000
Message-ID: <129843.rc667337841@nixpkgs.nixlore.dev>
In-Reply-To: <129843.patch.1dbc93ad5431@nixpkgs.nixlore.dev>
References: <129843@nixpkgs.nixlore.dev> <129843.patch.1dbc93ad5431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129843#discussion_r667337841
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ratelim/default.nix b/pkgs/development/python-modules/ratelim/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "0qznfp5jayp612yv7zrxz1mfp34n1zqa6aj8i1zjrrhiv3zfq7fx";
> +  };
> +
> +  propagatedBuildInputs = [
> +    decorator
> +  ];
> +
> +  pythonImportsCheck = [ "ratelim" ];

Disable the checkPhase if the library doesn't have any tests.

```suggestion
  pythonImportsCheck = [ "ratelim" ];
  
  # package has no tests
  doCheck = false;
```

But we also could run https://github.com/themiurgo/ratelim/blob/0.1.1/ratelim/__init__.py#L71-L90 instead?
