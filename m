From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.django_4: 4.2 -> 4.2.1
Date: Thu, 04 May 2023 20:17:51 +0000
Message-ID: <229894.c1535357872@nixpkgs.nixlore.dev>
In-Reply-To: <229894@nixpkgs.nixlore.dev>
References: <229894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229894#issuecomment-1535357872
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tandoor-recipes fails with both 4.2.1 and 4.1.9. @ambroisie
```
tandoor-recipes> building
tandoor-recipes> Traceback (most recent call last):
tandoor-recipes>   File "/build/source/manage.py", line 15, in <module>
tandoor-recipes>     execute_from_command_line(sys.argv)
tandoor-recipes>   File "/nix/store/p9rhwjlkvs6zqn02f16fyf4s74pcy378-python3.10-Django-4.1.9/lib/python3.10/site-packages/django/core/management/__init__.py", line 446, in execute_from_command_line
tandoor-recipes>     utility.execute()
tandoor-recipes>   File "/nix/store/p9rhwjlkvs6zqn02f16fyf4s74pcy378-python3.10-Django-4.1.9/lib/python3.10/site-packages/django/core/management/__init__.py", line 440, in execute
tandoor-recipes>     self.fetch_command(subcommand).run_from_argv(self.argv)
tandoor-recipes>   File "/nix/store/p9rhwjlkvs6zqn02f16fyf4s74pcy378-python3.10-Django-4.1.9/lib/python3.10/site-packages/django/core/management/base.py", line 402, in run_from_argv
tandoor-recipes>     self.execute(*args, **cmd_options)
tandoor-recipes>   File "/nix/store/p9rhwjlkvs6zqn02f16fyf4s74pcy378-python3.10-Django-4.1.9/lib/python3.10/site-packages/django/core/management/base.py", line 448, in execute
tandoor-recipes>     output = self.handle(*args, **options)
tandoor-recipes>   File "/nix/store/cfcqmi293cxm8v4l9l0v5n5skwxz2mzq-python3.10-django-js-reverse-unstable-2022-09-16/lib/python3.10/site-packages/django_js_reverse/management/commands/collectstatic_js_reverse.py", line 42, in handle
tandoor-recipes>     content = generate_js(default_urlresolver)
tandoor-recipes>   File "/nix/store/cfcqmi293cxm8v4l9l0v5n5skwxz2mzq-python3.10-django-js-reverse-unstable-2022-09-16/lib/python3.10/site-packages/django_js_reverse/core.py", line 165, in generate_js
tandoor-recipes>     data = generate_json(default_urlresolver, script_prefix)
tandoor-recipes>   File "/nix/store/cfcqmi293cxm8v4l9l0v5n5skwxz2mzq-python3.10-django-js-reverse-unstable-2022-09-16/lib/python3.10/site-packages/django_js_reverse/core.py", line 114, in generate_json
tandoor-recipes>     urls = sorted(list(prepare_url_list(default_urlresolver)))
tandoor-recipes>   File "/nix/store/cfcqmi293cxm8v4l9l0v5n5skwxz2mzq-python3.10-django-js-reverse-unstable-2022-09-16/lib/python3.10/site-packages/django_js_reverse/core.py", line 80, in prepare_url_list
tandoor-recipes>     for url_name in urlresolver.reverse_dict.keys():
tandoor-recipes>   File "/nix/store/p9rhwjlkvs6zqn02f16fyf4s74pcy378-python3.10-Django-4.1.9/lib/python3.10/site-packages/django/urls/resolvers.py", line 619, in reverse_dict
tandoor-recipes>     self._populate()
tandoor-recipes>   File "/nix/store/p9rhwjlkvs6zqn02f16fyf4s74pcy378-python3.10-Django-4.1.9/lib/python3.10/site-packages/django/urls/resolvers.py", line 543, in _populate
tandoor-recipes>     for url_pattern in reversed(self.url_patterns):
tandoor-recipes>   File "/nix/store/p9rhwjlkvs6zqn02f16fyf4s74pcy378-python3.10-Django-4.1.9/lib/python3.10/site-packages/django/utils/functional.py", line 57, in __get__
tandoor-recipes>     res = instance.__dict__[self.name] = self.func(instance)
tandoor-recipes>   File "/nix/store/p9rhwjlkvs6zqn02f16fyf4s74pcy378-python3.10-Django-4.1.9/lib/python3.10/site-packages/django/urls/resolvers.py", line 715, in url_patterns
tandoor-recipes>     patterns = getattr(self.urlconf_module, "urlpatterns", self.urlconf_module)
tandoor-recipes>   File "/nix/store/p9rhwjlkvs6zqn02f16fyf4s74pcy378-python3.10-Django-4.1.9/lib/python3.10/site-packages/django/utils/functional.py", line 57, in __get__
tandoor-recipes>     res = instance.__dict__[self.name] = self.func(instance)
tandoor-recipes>   File "/nix/store/p9rhwjlkvs6zqn02f16fyf4s74pcy378-python3.10-Django-4.1.9/lib/python3.10/site-packages/django/urls/resolvers.py", line 708, in urlconf_module
tandoor-recipes>     return import_module(self.urlconf_name)
tandoor-recipes>   File "/nix/store/6jx4nc20v3cfphlbypqid30q41i5vh5x-python3-3.10.11/lib/python3.10/importlib/__init__.py", line 126, in import_module
tandoor-recipes>     return _bootstrap._gcd_import(name[level:], package, level)
tandoor-recipes>   File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
tandoor-recipes>   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
tandoor-recipes>   File "<frozen importlib._bootstrap>", line 1006, in _find_and_load_unlocked
tandoor-recipes>   File "<frozen importlib._bootstrap>", line 688, in _load_unlocked
tandoor-recipes>   File "<frozen importlib._bootstrap_external>", line 883, in exec_module
tandoor-recipes>   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
tandoor-recipes>   File "/build/source/recipes/urls.py", line 25, in <module>
tandoor-recipes>     path('', include('cookbook.urls')),
tandoor-recipes>   File "/nix/store/p9rhwjlkvs6zqn02f16fyf4s74pcy378-python3.10-Django-4.1.9/lib/python3.10/site-packages/django/urls/conf.py", line 38, in include
tandoor-recipes>     urlconf_module = import_module(urlconf_module)
tandoor-recipes>   File "/nix/store/6jx4nc20v3cfphlbypqid30q41i5vh5x-python3-3.10.11/lib/python3.10/importlib/__init__.py", line 126, in import_module
tandoor-recipes>     return _bootstrap._gcd_import(name[level:], package, level)
tandoor-recipes>   File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
tandoor-recipes>   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
tandoor-recipes>   File "<frozen importlib._bootstrap>", line 1006, in _find_and_load_unlocked
tandoor-recipes>   File "<frozen importlib._bootstrap>", line 688, in _load_unlocked
tandoor-recipes>   File "<frozen importlib._bootstrap_external>", line 883, in exec_module
tandoor-recipes>   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
tandoor-recipes>   File "/build/source/cookbook/urls.py", line 16, in <module>
tandoor-recipes>     from .views import api, data, delete, edit, import_export, lists, new, telegram, views
tandoor-recipes>   File "/build/source/cookbook/views/__init__.py", line 1, in <module>
tandoor-recipes>     import cookbook.views.api
tandoor-recipes>   File "/build/source/cookbook/views/api.py", line 49, in <module>
tandoor-recipes>     from cookbook.forms import ImportForm
tandoor-recipes>   File "/build/source/cookbook/forms.py", line 169, in <module>
tandoor-recipes>     class ImportForm(ImportExportBase):
tandoor-recipes>   File "/build/source/cookbook/forms.py", line 170, in ImportForm
tandoor-recipes>     files = forms.FileField(required=True, widget=forms.ClearableFileInput(attrs={'multiple': True}))
tandoor-recipes>   File "/nix/store/p9rhwjlkvs6zqn02f16fyf4s74pcy378-python3.10-Django-4.1.9/lib/python3.10/site-packages/django/forms/widgets.py", line 427, in __init__
tandoor-recipes>     raise ValueError(
tandoor-recipes> ValueError: ClearableFileInput doesn't support uploading multiple files.
