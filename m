From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylint-exit: init at 1.2.0
Date: Tue, 26 Oct 2021 11:13:52 +0000
Message-ID: <136277.rc736418405@nixpkgs.nixlore.dev>
In-Reply-To: <136277.patch.fb37aecd66d4@nixpkgs.nixlore.dev>
References: <136277@nixpkgs.nixlore.dev> <136277.patch.fb37aecd66d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136277#discussion_r736418405
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pylint-exit/default.nix b/pkgs/development/tools/pylint-exit/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  # See https://github.com/jongracecox/pylint-exit/pull/7
> +  buildInputs = [ m2r ];
> +
> +  # setup.py reads its version from the TRAVIS_TAG environment variable
> +  TRAVIS_TAG = version;
> +
> +  checkPhase = ''
> +    ${python}/bin/python -m doctest pylint_exit.py

```suggestion
    ${python.interpreter} -m doctest pylint_exit.py
```
