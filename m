From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.sphinxcontrib-openapi: unbreak, switch to cilium fork
Date: Thu, 25 Aug 2022 18:34:41 +0000
Message-ID: <188280.rc955296462@nixpkgs.nixlore.dev>
In-Reply-To: <188280@nixpkgs.nixlore.dev>
References: <188280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188280#discussion_r955296462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx_mdinclude/default.nix b/pkgs/development/python-modules/sphinx_mdinclude/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "sphinx_mdinclude";
> +  version = "0.5.1";
> +  format = "flit";
> +
> +  src = fetchPypi {
> +    inherit pname version;

```suggestion
  pname = "sphinx-mdinclude";
  version = "0.5.1";
  format = "flit";

  src = fetchPypi {
    pname = "sphinx_mdinclude";
    inherit version;
```
