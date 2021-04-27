From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bpython: fix build
Date: Tue, 27 Apr 2021 18:51:42 +0000
Message-ID: <120909.rc621504960@nixpkgs.nixlore.dev>
In-Reply-To: <120909.patch.afdf5089e71d@nixpkgs.nixlore.dev>
References: <120909@nixpkgs.nixlore.dev> <120909.patch.afdf5089e71d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120909#discussion_r621504960
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cwcwidth/default.nix b/pkgs/development/python-modules/cwcwidth/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1azrphpkcyggg38xvkfb9dpc4xmmm90p02kf8dkqd4d6j5w96aj8";
> +  };
> +
> +  nativeBuildInputs = [ cython ];
> +

```suggestion

  pythonImportsCheck = [ "cwcwidth" ];
  checkInputs = [ pytestCheckHook ];
```
Includes tests.
