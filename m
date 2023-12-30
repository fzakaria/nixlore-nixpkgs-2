From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.PyLaTeX: init at 1.4.2
Date: Sat, 30 Dec 2023 21:11:17 +0000
Message-ID: <203093.rc1438716494@nixpkgs.nixlore.dev>
In-Reply-To: <203093.patch.20172d624ead@nixpkgs.nixlore.dev>
References: <203093@nixpkgs.nixlore.dev> <203093.patch.20172d624ead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203093#discussion_r1438716494
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylatex/default.nix b/pkgs/development/python-modules/pylatex/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  propagatedBuildInputs = [ ordered-set ];
> +
> +  pythonImportsCheck = [
> +    "pylatex"
> +    "pylatex.base_classes"
> +  ];
> +

```suggestion

  nativeCheckInputs = [
    pytestCheckHook
    matplotlib
    quantities
    (texlive.combine { inherit (texlive)
      scheme-small
      lastpage
      collection-fontsrecommended
    ;})
  ];

```
