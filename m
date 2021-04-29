From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.sphinx-markdown-parser: init at 0.2.4
Date: Thu, 29 Apr 2021 02:59:30 +0000
Message-ID: <120115.rc622701027@nixpkgs.nixlore.dev>
In-Reply-To: <120115.patch.03e55dac96d0@nixpkgs.nixlore.dev>
References: <120115@nixpkgs.nixlore.dev> <120115.patch.03e55dac96d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120115#discussion_r622701027
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-markdown-parser/default.nix b/pkgs/development/python-modules/sphinx-markdown-parser/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  propagatedBuildInputs = [ sphinx markdown CommonMark pydash pyyaml unify yapf recommonmark ];
> +
> +  # Avoids running broken tests in test_markdown.py
> +  checkPhase = ''
> +    ${python.interpreter} -m unittest -v tests/test_basic.py tests/test_sphinx.py
> +  '';
> +

```suggestion

  pythonImportsCheck = [ "sphinx_markdown_parser" ];

```
