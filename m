From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archivebox: relax django3 constraint
Date: Mon, 15 Aug 2022 17:20:07 +0000
Message-ID: <186817.c1215427266@nixpkgs.nixlore.dev>
In-Reply-To: <186817@nixpkgs.nixlore.dev>
References: <186817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186817#issuecomment-1215427266
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sadly `archivebox init` throws an error. could be an effect of the relaxed django version:
```
[nix-shell:/tmp/archivebox]$ archivebox init
[i] [2022-08-15 17:18:38] ArchiveBox v0.6.2: archivebox init
    > /tmp/archivebox

Traceback (most recent call last):
  File "/nix/store/nwrk3qxdf8ll7zjgfa979cipwnypr5bh-archivebox-0.6.2/bin/.archivebox-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/nwrk3qxdf8ll7zjgfa979cipwnypr5bh-archivebox-0.6.2/lib/python3.10/site-packages/archivebox/cli/__init__.py", line 140, in main
    run_subcommand(
  File "/nix/store/nwrk3qxdf8ll7zjgfa979cipwnypr5bh-archivebox-0.6.2/lib/python3.10/site-packages/archivebox/cli/__init__.py", line 74, in run_subcommand
    setup_django(in_memory_db=subcommand in fake_db, check_db=cmd_requires_db and not init_pending)
  File "/nix/store/nwrk3qxdf8ll7zjgfa979cipwnypr5bh-archivebox-0.6.2/lib/python3.10/site-packages/archivebox/config.py", line 1136, in setup_django
    django.setup()
  File "/nix/store/b2g9kp4y8qqzh3b59di3gwavpqhqmapi-python3.10-django-3.2.14/lib/python3.10/site-packages/django/__init__.py", line 24, in setup
    apps.populate(settings.INSTALLED_APPS)
  File "/nix/store/b2g9kp4y8qqzh3b59di3gwavpqhqmapi-python3.10-django-3.2.14/lib/python3.10/site-packages/django/apps/registry.py", line 114, in populate
    app_config.import_models()
  File "/nix/store/b2g9kp4y8qqzh3b59di3gwavpqhqmapi-python3.10-django-3.2.14/lib/python3.10/site-packages/django/apps/config.py", line 301, in import_models
    self.models_module = import_module(models_module_name)
  File "/nix/store/rc9cz7z4qlgmsbwvpw2acig5g2rdws46-python3-3.10.5/lib/python3.10/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1006, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 688, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 883, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/nix/store/nwrk3qxdf8ll7zjgfa979cipwnypr5bh-archivebox-0.6.2/lib/python3.10/site-packages/archivebox/core/models.py", line 87, in <module>
    class Snapshot(models.Model):
  File "/nix/store/b2g9kp4y8qqzh3b59di3gwavpqhqmapi-python3.10-django-3.2.14/lib/python3.10/site-packages/django/db/models/base.py", line 161, in __new__
    new_class.add_to_class(obj_name, obj)
  File "/nix/store/b2g9kp4y8qqzh3b59di3gwavpqhqmapi-python3.10-django-3.2.14/lib/python3.10/site-packages/django/db/models/base.py", line 326, in add_to_class
    value.contribute_to_class(cls, name)
  File "/nix/store/b2g9kp4y8qqzh3b59di3gwavpqhqmapi-python3.10-django-3.2.14/lib/python3.10/site-packages/django/db/models/fields/related.py", line 1635, in contribute_to_class
    self.remote_field.through = create_many_to_many_intermediary_model(self, cls)
  File "/nix/store/b2g9kp4y8qqzh3b59di3gwavpqhqmapi-python3.10-django-3.2.14/lib/python3.10/site-packages/django/db/models/fields/related.py", line 1104, in create_many_to_many_intermediary_model
    return type(name, (models.Model,), {
  File "/nix/store/b2g9kp4y8qqzh3b59di3gwavpqhqmapi-python3.10-django-3.2.14/lib/python3.10/site-packages/django/db/models/base.py", line 320, in __new__
    new_class._prepare()
  File "/nix/store/b2g9kp4y8qqzh3b59di3gwavpqhqmapi-python3.10-django-3.2.14/lib/python3.10/site-packages/django/db/models/base.py", line 333, in _prepare
    opts._prepare(cls)
  File "/nix/store/b2g9kp4y8qqzh3b59di3gwavpqhqmapi-python3.10-django-3.2.14/lib/python3.10/site-packages/django/db/models/options.py", line 285, in _prepare
    pk_class = self._get_default_pk_class()
  File "/nix/store/b2g9kp4y8qqzh3b59di3gwavpqhqmapi-python3.10-django-3.2.14/lib/python3.10/site-packages/django/db/models/options.py", line 246, in _get_default_pk_class
    raise ValueError(
ValueError: Primary key 'django.db.models.UUIDField' referred by core.apps.CoreConfig.default_auto_field must subclass AutoField.
```
