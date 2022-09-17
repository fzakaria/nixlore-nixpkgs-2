From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Sat, 17 Sep 2022 17:54:07 +0000
Message-ID: <191532.rc973611908@nixpkgs.nixlore.dev>
In-Reply-To: <191532.patch.20c95ad03a73@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.patch.20c95ad03a73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r973611908
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-js-reverse/default.nix b/pkgs/development/python-modules/django-js-reverse/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    nodejs
> +    js2py
> +    six
> +  ];
> +
> +  checkPhase = [
> +    "python django_js_reverse/tests/unit_tests.py"
> +  ];

```suggestion
  checkPhase = ''
    ${python.interpreter} django_js_reverse/tests/unit_tests.py
  '';
```
