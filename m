From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.sphinx-sitemap: init at 2.5.1
Date: Wed, 11 Oct 2023 00:33:09 +0000
Message-ID: <260274.rc1353701759@nixpkgs.nixlore.dev>
In-Reply-To: <260274.patch.67a7b75bbdb5@nixpkgs.nixlore.dev>
References: <260274@nixpkgs.nixlore.dev> <260274.patch.67a7b75bbdb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260274#discussion_r1353701759
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-sitemap/default.nix b/pkgs/development/python-modules/sphinx-sitemap/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +,
> +}:
> +let
> +  pname = "sphinx-sitemap";
> +  version = "2.5.1";
> +in
> +buildPythonPackage {
> +  inherit pname version;

```suggestion
  inherit pname version;
  pyproject = true;
```

Use the PEP517 builder. This might requires `setuptools` in `nativeBuildInputs`.
