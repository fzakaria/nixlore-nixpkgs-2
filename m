From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add pythonPackages.csv-diff and dependencies
Date: Mon, 22 Nov 2021 13:17:51 +0000
Message-ID: <146990.rc754268612@nixpkgs.nixlore.dev>
In-Reply-To: <146990.r812519159@nixpkgs.nixlore.dev>
References: <146990@nixpkgs.nixlore.dev> <146990.r812519159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146990#discussion_r754268612
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dictdiffer/default.nix b/pkgs/development/python-modules/dictdiffer/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    pytest
> +    pytest-cov
> +    pytest-isort
> +    pytest-pycodestyle
> +    pytest-pydocstyle
> +    pytest-runner
> +    sphinx
> +    tox

```suggestion
    sphinx
```
We don't run tests through tox because that is causing sometimes issues.
pytest-runner is useless in nixpkgs.
checkPhase should never run linter like isort, pycodestyle or pydocstyle to make upgrades on those linters less painfull.
cov report is never generated because it slows down the tests, it can't be submmited which makes it useless.
