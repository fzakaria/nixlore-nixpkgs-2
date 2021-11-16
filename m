From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.allure-pytest: init at 2.9.45
Date: Tue, 16 Nov 2021 09:23:03 +0000
Message-ID: <142396.rc750069587@nixpkgs.nixlore.dev>
In-Reply-To: <142396.patch.5a13ad11ee26@nixpkgs.nixlore.dev>
References: <142396@nixpkgs.nixlore.dev> <142396.patch.5a13ad11ee26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142396#discussion_r750069587
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/allure-python-commons/default.nix b/pkgs/development/python-modules/allure-python-commons/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  checkPhase = ''
> +    python -m doctest ./src/utils.py
> +    python -m doctest ./src/mapping.py
> +
> +    flake8 src/
> +  '';

```suggestion
  checkPhase = ''
    ${python.interpreter} -m doctest ./src/utils.py
    ${python.interpreter} -m doctest ./src/mapping.py
  '';
```
Running lint tests is only prone to new errors when we update flake8 but does not ensure the code is functioning correct.
