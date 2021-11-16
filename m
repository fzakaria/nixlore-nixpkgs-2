From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.allure-pytest: init at 2.9.45
Date: Tue, 16 Nov 2021 09:23:37 +0000
Message-ID: <142396.rc750070088@nixpkgs.nixlore.dev>
In-Reply-To: <142396.patch.449564ccce5a@nixpkgs.nixlore.dev>
References: <142396@nixpkgs.nixlore.dev> <142396.patch.449564ccce5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142396#discussion_r750070088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/allure-python-commons-test/default.nix b/pkgs/development/python-modules/allure-python-commons-test/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  propagatedBuildInputs = [ attrs pluggy six pyhamcrest ];
> +
> +  checkPhase = ''
> +    python -m doctest ./src/container.py
> +    python -m doctest ./src/report.py
> +    python -m doctest ./src/label.py
> +    python -m doctest ./src/result.py

```suggestion
    ${python.interpreter} -m doctest ./src/container.py
    ${python.interpreter} -m doctest ./src/report.py
    ${python.interpreter} -m doctest ./src/label.py
    ${python.interpreter} -m doctest ./src/result.py
```
