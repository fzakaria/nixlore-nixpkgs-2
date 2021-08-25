From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.numdifftools: init at 0.9.39
Date: Wed, 25 Aug 2021 11:30:43 +0000
Message-ID: <102151.rc695662178@nixpkgs.nixlore.dev>
In-Reply-To: <102151.patch.39d78b67ecad@nixpkgs.nixlore.dev>
References: <102151@nixpkgs.nixlore.dev> <102151.patch.39d78b67ecad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102151#discussion_r695662178
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/algopy/default.nix b/pkgs/development/python-modules/algopy/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  checkInputs = [ python nose ];
> +
> +  propagatedBuildInputs = [ numpy scipy ];
> +  # unittests fail, but still builds
> +  # see https://github.com/b45ch1/algopy/issues/55
> +  checkPhase = ''
> +    python -c "import algopy; algopy.test()"

```suggestion
    ${python.interpreter} -c "import algopy; algopy.test()"
```
