From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django_silk: 4.1.0 -> 5.0.1
Date: Thu, 28 Jul 2022 02:23:30 +0000
Message-ID: <168137.c1197577412@nixpkgs.nixlore.dev>
In-Reply-To: <168137@nixpkgs.nixlore.dev>
References: <168137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168137#issuecomment-1197577412
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I honestly was just browsing old, "forgotten" PRs to see what could be brought up to date, this looked like one.

The version 4.1.0 in master fails for a similar reason (sandbox enabled):
```
running install tests
Traceback (most recent call last):
  File "/private/tmp/nix-build-python3.10-django-silk-4.1.0.drv-0/source/project/manage.py", line 12, in <module>
    execute_from_command_line(sys.argv)
  File "/nix/store/x93dmvasq9h27qn4mcijmm50lgvcpm9a-python3.10-django-3.2.14/lib/python3.10/site-packages/django/core/management/__init__.py", line 419, in execute_from_command_line
    utility.execute()
  File "/nix/store/x93dmvasq9h27qn4mcijmm50lgvcpm9a-python3.10-django-3.2.14/lib/python3.10/site-packages/django/core/management/__init__.py", line 363, in execute
    settings.INSTALLED_APPS
  File "/nix/store/x93dmvasq9h27qn4mcijmm50lgvcpm9a-python3.10-django-3.2.14/lib/python3.10/site-packages/django/conf/__init__.py", line 82, in __getattr__
    self._setup(name)
  File "/nix/store/x93dmvasq9h27qn4mcijmm50lgvcpm9a-python3.10-django-3.2.14/lib/python3.10/site-packages/django/conf/__init__.py", line 69, in _setup
    self._wrapped = Settings(settings_module)
  File "/nix/store/x93dmvasq9h27qn4mcijmm50lgvcpm9a-python3.10-django-3.2.14/lib/python3.10/site-packages/django/conf/__init__.py", line 205, in __init__
    if zoneinfo_root.exists() and not zone_info_file.exists():
  File "/nix/store/76b5vjb1wkl7b38g8pazwv0p6pxmi53f-python3-3.10.5/lib/python3.10/pathlib.py", line 1290, in exists
    self.stat()
  File "/nix/store/76b5vjb1wkl7b38g8pazwv0p6pxmi53f-python3-3.10.5/lib/python3.10/pathlib.py", line 1097, in stat
    return self._accessor.stat(self, follow_symlinks=follow_symlinks)
PermissionError: [Errno 1] Operation not permitted: '/usr/share/zoneinfo'
```
But it builds on Hydra: https://hydra.nixos.org/job/nixpkgs/trunk/python39Packages.django_silk.x86_64-darwin
