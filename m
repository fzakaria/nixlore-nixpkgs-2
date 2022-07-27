From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django_silk: 4.1.0 -> 5.0.1
Date: Wed, 27 Jul 2022 02:39:10 +0000
Message-ID: <168137.c1196201386@nixpkgs.nixlore.dev>
In-Reply-To: <168137@nixpkgs.nixlore.dev>
References: <168137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168137#issuecomment-1196201386
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails for me on Darwin with sandbox enabled:
```
python3.10-django-silk> running install tests
python3.10-django-silk> /private/tmp/nix-build-python3.10-django-silk-5.0.1.drv-0/source/project /private/tmp/nix-build-python3.10-django-silk-5.0.1.drv-0/source
python3.10-django-silk> Traceback (most recent call last):
python3.10-django-silk>   File "/private/tmp/nix-build-python3.10-django-silk-5.0.1.drv-0/source/project/manage.py", line 11, in <module>
python3.10-django-silk>     execute_from_command_line(sys.argv)
python3.10-django-silk>   File "/nix/store/x93dmvasq9h27qn4mcijmm50lgvcpm9a-python3.10-django-3.2.14/lib/python3.10/site-packages/django/core/management/__init__.py", line 419, in execute_from_command_line
python3.10-django-silk>     utility.execute()
python3.10-django-silk>   File "/nix/store/x93dmvasq9h27qn4mcijmm50lgvcpm9a-python3.10-django-3.2.14/lib/python3.10/site-packages/django/core/management/__init__.py", line 363, in execute
python3.10-django-silk>     settings.INSTALLED_APPS
python3.10-django-silk>   File "/nix/store/x93dmvasq9h27qn4mcijmm50lgvcpm9a-python3.10-django-3.2.14/lib/python3.10/site-packages/django/conf/__init__.py", line 82, in __getattr__
python3.10-django-silk>     self._setup(name)
python3.10-django-silk>   File "/nix/store/x93dmvasq9h27qn4mcijmm50lgvcpm9a-python3.10-django-3.2.14/lib/python3.10/site-packages/django/conf/__init__.py", line 69, in _setup
python3.10-django-silk>     self._wrapped = Settings(settings_module)
python3.10-django-silk>   File "/nix/store/x93dmvasq9h27qn4mcijmm50lgvcpm9a-python3.10-django-3.2.14/lib/python3.10/site-packages/django/conf/__init__.py", line 205, in __init__
python3.10-django-silk>     if zoneinfo_root.exists() and not zone_info_file.exists():
python3.10-django-silk>   File "/nix/store/76b5vjb1wkl7b38g8pazwv0p6pxmi53f-python3-3.10.5/lib/python3.10/pathlib.py", line 1290, in exists
python3.10-django-silk>     self.stat()
python3.10-django-silk>   File "/nix/store/76b5vjb1wkl7b38g8pazwv0p6pxmi53f-python3-3.10.5/lib/python3.10/pathlib.py", line 1097, in stat
python3.10-django-silk>     return self._accessor.stat(self, follow_symlinks=follow_symlinks)
python3.10-django-silk> PermissionError: [Errno 1] Operation not permitted: '/usr/share/zoneinfo'
```
It works when the sandbox is disabled.
