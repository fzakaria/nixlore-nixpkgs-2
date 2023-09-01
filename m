From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.django-rapyd-modernauth: init at 0.0.4
Date: Fri, 01 Sep 2023 03:50:02 +0000
Message-ID: <237640.c1702116889@nixpkgs.nixlore.dev>
In-Reply-To: <237640@nixpkgs.nixlore.dev>
References: <237640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237640#issuecomment-1702116889
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails after rebasing on master :|
```
python3.10-django-rapyd-modernauth> running install tests
python3.10-django-rapyd-modernauth> base64: write error: Broken pipe
python3.10-django-rapyd-modernauth> base64: write error
python3.10-django-rapyd-modernauth> 2023-09-01 03:48:33,701 CRITICAL testproject Uncaught exception
python3.10-django-rapyd-modernauth> Traceback (most recent call last):
python3.10-django-rapyd-modernauth>   File "/build/source/./testrunner.py", line 33, in <module>
python3.10-django-rapyd-modernauth>     main()
python3.10-django-rapyd-modernauth>   File "/build/source/./testrunner.py", line 18, in main
python3.10-django-rapyd-modernauth>     django.setup()
python3.10-django-rapyd-modernauth>   File "/nix/store/4y4y0y3asww53w03hy5xlplambdam7qp-python3.10-Django-4.2.4/lib/python3.10/site-packages/django/__init__.py", line 24, in setup
python3.10-django-rapyd-modernauth>     apps.populate(settings.INSTALLED_APPS)
python3.10-django-rapyd-modernauth>   File "/nix/store/4y4y0y3asww53w03hy5xlplambdam7qp-python3.10-Django-4.2.4/lib/python3.10/site-packages/django/apps/registry.py", line 116, in populate
python3.10-django-rapyd-modernauth>     app_config.import_models()
python3.10-django-rapyd-modernauth>   File "/nix/store/4y4y0y3asww53w03hy5xlplambdam7qp-python3.10-Django-4.2.4/lib/python3.10/site-packages/django/apps/config.py", line 269, in import_models
python3.10-django-rapyd-modernauth>     self.models_module = import_module(models_module_name)
python3.10-django-rapyd-modernauth>   File "/nix/store/pkj7cgmz66assy7l18zc7j992npb41nx-python3-3.10.12/lib/python3.10/importlib/__init__.py", line 126, in import_module
python3.10-django-rapyd-modernauth>     return _bootstrap._gcd_import(name[level:], package, level)
python3.10-django-rapyd-modernauth>   File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
python3.10-django-rapyd-modernauth>   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
python3.10-django-rapyd-modernauth>   File "<frozen importlib._bootstrap>", line 1006, in _find_and_load_unlocked
python3.10-django-rapyd-modernauth>   File "<frozen importlib._bootstrap>", line 688, in _load_unlocked
python3.10-django-rapyd-modernauth>   File "<frozen importlib._bootstrap_external>", line 883, in exec_module
python3.10-django-rapyd-modernauth>   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
python3.10-django-rapyd-modernauth>   File "/build/source/modernauth/models.py", line 3, in <module>
python3.10-django-rapyd-modernauth>     from django.utils.translation import ugettext_lazy as _
python3.10-django-rapyd-modernauth> ImportError: cannot import name 'ugettext_lazy' from 'django.utils.translation' (/nix/store/4y4y0y3asww53w03hy5xlplambdam7qp-python3.10-Django-4.2.4/lib/python3.10/site-packages/django/utils/translation/__init__.py)
```
