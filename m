From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] baserow: init at 1.10.1
Date: Sun, 03 Jul 2022 10:40:36 +0000
Message-ID: <177735.c1173056662@nixpkgs.nixlore.dev>
In-Reply-To: <177735@nixpkgs.nixlore.dev>
References: <177735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177735#issuecomment-1173056662
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was able to fix most of the tests in the new added python modules :)
Unfortunately the baserow tests look difficult. Looks like the tests need to import `baserow` itself?
Not sure if they will work on NixOS

```
  File "/nix/store/mrxwng763pprj79ky0zw48fcsrlriv3y-python3.9-pytest-django-4.5.2/lib/python3.9/site-packages/pytest_django/plugin.py", line 353, in >
    _setup_django()
  File "/nix/store/mrxwng763pprj79ky0zw48fcsrlriv3y-python3.9-pytest-django-4.5.2/lib/python3.9/site-packages/pytest_django/plugin.py", line 236, in >
    django.setup()
  File "/nix/store/65a2m37xd63hdw9cxq6dwxvdm157ylvb-python3.9-django-3.2.13/lib/python3.9/site-packages/django/__init__.py", line 24, in setup
    apps.populate(settings.INSTALLED_APPS)
  File "/nix/store/65a2m37xd63hdw9cxq6dwxvdm157ylvb-python3.9-django-3.2.13/lib/python3.9/site-packages/django/apps/registry.py", line 122, in popula>
    app_config.ready()
  File "/nix/store/8mgk2qaypywc5nk07y2fp9ghmm319zfj-python3.9-baserow-1.10.1/lib/python3.9/site-packages/baserow/contrib/database/apps.py", line 61, >
    from .action.scopes import TableActionScopeType
ModuleNotFoundError: No module named 'baserow.contrib.database.action'
```
