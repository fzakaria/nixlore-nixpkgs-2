From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Sat, 11 Jun 2022 12:38:47 +0000
Message-ID: <175919.c1152918786@nixpkgs.nixlore.dev>
In-Reply-To: <175919@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#issuecomment-1152918786
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I just saw that we have 29 commits here. Can you please squash them to one per package, the maintainer addition and one for the service?
>
> Yes, of course - wasn't sure it that would be squashed into one anyways. But first got the order wrong, then saw your comment regarding preBuilt/postPatch ;)
>
> healthchecks package uses the nixos test which uses the module, which uses the package. So should I split that in 3 commits, 2 commits, or leave it at one? With 2 commits the test declaration in the package would be broken, but that might not hurt as it's `passthru`?

I didn't see that. 👀

You can split them if you want.

But we got a far more important problem
```
machine # [  985.130426] healthchecks-manage[6197]: Traceback (most recent call last):
machine # [  985.134175] healthchecks-manage[6197]:   File "/nix/store/g7smd1c8j9wxbhlh7a9awp9bwh2v5yc6-healthchecks-2.1/opt/healthchecks/manage.py", line 10, in <module>
machine # [  985.143306] healthchecks-manage[6197]:     execute_from_command_line(sys.argv)
machine # [  985.144127] healthchecks-manage[6197]:   File "/nix/store/qhxbd0ipdg8zkwpmzzw0s2qspkjmyi89-python3.9-Django-4.0.5/lib/python3.9/site-packages/django/core/management/__init__.py", line 446, in execute_from_command_line
machine # [  985.152283] healthchecks-manage[6197]:     utility.execute()
machine # [  985.152931] healthchecks-manage[6197]:   File "/nix/store/qhxbd0ipdg8zkwpmzzw0s2qspkjmyi89-python3.9-Django-4.0.5/lib/python3.9/site-packages/django/core/management/__init__.py", line 420, in execute
machine # [  985.158214] healthchecks-manage[6197]:     django.setup()
machine # [  985.158821] healthchecks-manage[6197]:   File "/nix/store/qhxbd0ipdg8zkwpmzzw0s2qspkjmyi89-python3.9-Django-4.0.5/lib/python3.9/site-packages/django/__init__.py", line 24, in setup
machine # [  985.164348] healthchecks-manage[6197]:     apps.populate(settings.INSTALLED_APPS)
machine # [  985.166198] healthchecks-manage[6197]:   File "/nix/store/qhxbd0ipdg8zkwpmzzw0s2qspkjmyi89-python3.9-Django-4.0.5/lib/python3.9/site-packages/django/apps/registry.py", line 116, in populate
machine # [  985.174279] healthchecks-manage[6197]:     app_config.import_models()
machine # [  985.174985] healthchecks-manage[6197]:   File "/nix/store/qhxbd0ipdg8zkwpmzzw0s2qspkjmyi89-python3.9-Django-4.0.5/lib/python3.9/site-packages/django/apps/config.py", line 304, in import_models
machine # [  985.182267] healthchecks-manage[6197]:     self.models_module = import_module(models_module_name)
machine # [  985.183228] healthchecks-manage[6197]:   File "/nix/store/553d7c4xcwp9j1a1gb9cb1s9ry3x1pi9-python3-3.9.13/lib/python3.9/importlib/__init__.py", line 127, in import_module
machine # [  985.191289] healthchecks-manage[6197]:     return _bootstrap._gcd_import(name[level:], package, level)
machine # [  985.192270] healthchecks-manage[6197]:   File "<frozen importlib._bootstrap>", line 1030, in _gcd_import
machine # [  985.193280] healthchecks-manage[6197]:   File "<frozen importlib._bootstrap>", line 1007, in _find_and_load
machine # [  985.198192] healthchecks-manage[6197]:   File "<frozen importlib._bootstrap>", line 986, in _find_and_load_unlocked
machine # [  985.200196] healthchecks-manage[6197]:   File "<frozen importlib._bootstrap>", line 680, in _load_unlocked
machine # [  985.202173] healthchecks-manage[6197]:   File "<frozen importlib._bootstrap_external>", line 850, in exec_module
machine # [  985.210270] healthchecks-manage[6197]:   File "<frozen importlib._bootstrap>", line 228, in _call_with_frames_removed
machine # [  985.211368] healthchecks-manage[6197]:   File "/nix/store/g7smd1c8j9wxbhlh7a9awp9bwh2v5yc6-healthchecks-2.1/opt/healthchecks/hc/accounts/models.py", line 15, in <module>
machine # [  985.213170] healthchecks-manage[6197]:     from fido2.ctap2 import AttestedCredentialData
machine # [  985.218064] healthchecks-manage[6197]: ImportError: cannot import name 'AttestedCredentialData' from 'fido2.ctap2' (/nix/store/y6akv8dbi79nqwc9hzvrycfjkqd358gq-python3.9-fido2-1.0.0/lib/python3.9/site-packages/fido2/ctap2/__init__.py)
```
