From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-rest-swagger: init at 2.2.0
Date: Thu, 11 May 2023 07:34:18 +0000
Message-ID: <230886.rc1190752565@nixpkgs.nixlore.dev>
In-Reply-To: <230886.patch.747eed952f7b@nixpkgs.nixlore.dev>
References: <230886@nixpkgs.nixlore.dev> <230886.patch.747eed952f7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230886#discussion_r1190752565
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-rest-swagger/default.nix b/pkgs/development/python-modules/django-rest-swagger/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    coreapi
> +    openapi-codec
> +    simplejson
> +    django
> +    djangorestframework
> +  ];
> +
> +  # Test raises django.core.exceptions.ImproperlyConfigured

Is it possible to run tests with something like
```
  nativeCheckInputs = [
    pytest-django
    pytestCheckHook
  ];

  env.DJANGO_SETTINGS_MODULE = "django-rest-swagger.tests";
```
