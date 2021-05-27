From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.uproot: init at 4.0.8
Date: Thu, 27 May 2021 21:35:32 +0000
Message-ID: <124557.rc640984848@nixpkgs.nixlore.dev>
In-Reply-To: <124557.patch.9d84a8463953@nixpkgs.nixlore.dev>
References: <124557@nixpkgs.nixlore.dev> <124557.patch.9d84a8463953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124557#discussion_r640984848
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-hep-testdata/default.nix b/pkgs/development/python-modules/scikit-hep-testdata/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  nativeBuildInputs = [
> +    git
> +  ];
> +  buildInputs = [
> +    setuptools_scm
> +  ];
> +  propagatedBuildInputs = [
> +    importlib-resources

For the latest Python releases we should use the `importlib.resources` module which is part of the Python standard library.

Replace `importlib-resources` with

```suggestion
     ++ lib.optionals (pythonOlder "3.9") [ importlib-resources ];
```
