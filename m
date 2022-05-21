From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Seahub fails to start
Date: Sat, 21 May 2022 01:29:08 +0000
Message-ID: <173825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173825
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I did a fresh install of Seafile, seeking a simple replacement for NextCloud, and when I installed `Seafile`, `Seahub`, the WebUI part of the project fails.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set up seafile:
```
{ pkgs, config, ...}:
{
  services.seafile = {
    enable = true;
    workers = 8;
    seafileSettings.fileserver = {
      port = 8082;
      host = "127.0.0.1";
    };
    adminEmail = "PFCKrutonium@gmail.com";
    initialAdminPassword = "badPassword";
    ccnetSettings.General.SERVICE_URL = "seafile.krutonium.ca";
  };
}
```
2. Get this error:
```
May 20 21:20:09 uWebServer seahub-pre-start[120986]: Traceback (most recent call last):
May 20 21:20:09 uWebServer seahub-pre-start[120986]:   File "/nix/store/635ih8cwnvwiblb8aynr80l7qi8zimxs-python3.9-django-3.2.13/lib/python3.9/site-packages/django/apps/config.py", line 244, in create
May 20 21:20:09 uWebServer seahub-pre-start[120986]:     app_module = import_module(app_name)
May 20 21:20:09 uWebServer seahub-pre-start[120986]:   File "/nix/store/wnrc4daqbd6v5ifqlxsj75ky8556zy0p-python3-3.9.12/lib/python3.9/importlib/__init__.py", line 127, in import_module
May 20 21:20:09 uWebServer seahub-pre-start[120986]:     return _bootstrap._gcd_import(name[level:], package, level)
May 20 21:20:09 uWebServer seahub-pre-start[120986]:   File "<frozen importlib._bootstrap>", line 1030, in _gcd_import
May 20 21:20:09 uWebServer seahub-pre-start[120986]:   File "<frozen importlib._bootstrap>", line 1007, in _find_and_load
May 20 21:20:09 uWebServer seahub-pre-start[120986]:   File "<frozen importlib._bootstrap>", line 984, in _find_and_load_unlocked
May 20 21:20:09 uWebServer seahub-pre-start[120986]: ModuleNotFoundError: No module named 'drafts'
May 20 21:20:09 uWebServer seahub-pre-start[120986]: During handling of the above exception, another exception occurred:
May 20 21:20:09 uWebServer seahub-pre-start[120986]: Traceback (most recent call last):
May 20 21:20:09 uWebServer seahub-pre-start[120986]:   File "/nix/store/58j0ri3sah8rxhizfgwkg239b89205m5-seahub-8.0.8/.manage.py-wrapped", line 10, in <module>
May 20 21:20:09 uWebServer seahub-pre-start[120986]:     execute_from_command_line(sys.argv)
May 20 21:20:09 uWebServer seahub-pre-start[120986]:   File "/nix/store/635ih8cwnvwiblb8aynr80l7qi8zimxs-python3.9-django-3.2.13/lib/python3.9/site-packages/django/core/management/__init__.py", line 419, in execu>
May 20 21:20:09 uWebServer seahub-pre-start[120986]:     utility.execute()
May 20 21:20:09 uWebServer seahub-pre-start[120986]:   File "/nix/store/635ih8cwnvwiblb8aynr80l7qi8zimxs-python3.9-django-3.2.13/lib/python3.9/site-packages/django/core/management/__init__.py", line 395, in execu>
May 20 21:20:09 uWebServer seahub-pre-start[120986]:     django.setup()
May 20 21:20:09 uWebServer seahub-pre-start[120986]:   File "/nix/store/635ih8cwnvwiblb8aynr80l7qi8zimxs-python3.9-django-3.2.13/lib/python3.9/site-packages/django/__init__.py", line 24, in setup
May 20 21:20:09 uWebServer seahub-pre-start[120986]:     apps.populate(settings.INSTALLED_APPS)
May 20 21:20:09 uWebServer seahub-pre-start[120986]:   File "/nix/store/635ih8cwnvwiblb8aynr80l7qi8zimxs-python3.9-django-3.2.13/lib/python3.9/site-packages/django/apps/registry.py", line 91, in populate
May 20 21:20:09 uWebServer seahub-pre-start[120986]:     app_config = AppConfig.create(entry)
May 20 21:20:09 uWebServer seahub-pre-start[120986]:   File "/nix/store/635ih8cwnvwiblb8aynr80l7qi8zimxs-python3.9-django-3.2.13/lib/python3.9/site-packages/django/apps/config.py", line 246, in create
May 20 21:20:09 uWebServer seahub-pre-start[120986]:     raise ImproperlyConfigured(
May 20 21:20:09 uWebServer seahub-pre-start[120986]: django.core.exceptions.ImproperlyConfigured: Cannot import 'drafts'. Check that 'seahub.drafts.apps.DraftsConfig.name' is correct.
May 20 21:20:09 uWebServer systemd[1]: seahub.service: Control process exited, code=exited, status=1/FAILURE
```
Which appears to be because it's missing a module called `drafts`?
### Expected behavior
Ideally, it starts up and works

### Notify maintainers
@greizgh @schmittlauch

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.39, NixOS, 22.05 (Quokka), 22.05.20220518.48037fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0pre20220512_d354fc3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173825
