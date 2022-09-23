From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Fri, 23 Sep 2022 14:30:55 +0000
Message-ID: <191532.rc978739049@nixpkgs.nixlore.dev>
In-Reply-To: <191532.patch.83f5c2d5ecb0@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.patch.83f5c2d5ecb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r978739049
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tandoor-recipes/default.nix b/pkgs/applications/misc/tandoor-recipes/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +    django
> +    django-allauth
> +    django-annoying
> +    django-auth-ldap
> +    django-autocomplete-light
> +    django-cleanup
> +    django-cors-headers
> +    django-crispy-forms

```suggestion
    django-crispy-forms
    django-debug-toolbar
```
because
```
python3.10-tandoor-recipes> building
python3.10-tandoor-recipes> Traceback (most recent call last):
python3.10-tandoor-recipes>   File "/build/source/manage.py", line 15, in <module>
python3.10-tandoor-recipes>     execute_from_command_line(sys.argv)
python3.10-tandoor-recipes>   File "/nix/store/jqnsvh77gcd4i1860y5mb96chml9v2wa-python3.10-Django-4.1.1/lib/python3.10/site-packages/django/core/management/__init__.py", line 446, in execute_from_command_line
python3.10-tandoor-recipes>     utility.execute()
python3.10-tandoor-recipes>   File "/nix/store/jqnsvh77gcd4i1860y5mb96chml9v2wa-python3.10-Django-4.1.1/lib/python3.10/site-packages/django/core/management/__init__.py", line 420, in execute
python3.10-tandoor-recipes>     django.setup()
python3.10-tandoor-recipes>   File "/nix/store/jqnsvh77gcd4i1860y5mb96chml9v2wa-python3.10-Django-4.1.1/lib/python3.10/site-packages/django/__init__.py", line 24, in setup
python3.10-tandoor-recipes>     apps.populate(settings.INSTALLED_APPS)
python3.10-tandoor-recipes>   File "/nix/store/jqnsvh77gcd4i1860y5mb96chml9v2wa-python3.10-Django-4.1.1/lib/python3.10/site-packages/django/apps/registry.py", line 91, in populate
python3.10-tandoor-recipes>     app_config = AppConfig.create(entry)
python3.10-tandoor-recipes>   File "/nix/store/jqnsvh77gcd4i1860y5mb96chml9v2wa-python3.10-Django-4.1.1/lib/python3.10/site-packages/django/apps/config.py", line 193, in create
python3.10-tandoor-recipes>     import_module(entry)
python3.10-tandoor-recipes>   File "/nix/store/sz0j8k8ljh7y8qgyfxgqb3ws11bcy4gs-python3-3.10.6/lib/python3.10/importlib/__init__.py", line 126, in import_module
python3.10-tandoor-recipes>     return _bootstrap._gcd_import(name[level:], package, level)
python3.10-tandoor-recipes>   File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
python3.10-tandoor-recipes>   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
python3.10-tandoor-recipes>   File "<frozen importlib._bootstrap>", line 1004, in _find_and_load_unlocked
python3.10-tandoor-recipes> ModuleNotFoundError: No module named 'debug_toolbar'
