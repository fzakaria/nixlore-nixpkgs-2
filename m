From: "jariji" <jariji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't import palettable in Python
Date: Tue, 30 Aug 2022 04:19:43 +0000
Message-ID: <188919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188919
X-GitHub-Login: jariji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
% nix-shell -p '(import <nixos-unstable> {}).python310.withPackages(ps: with ps; [ palettable])' --run 'python -c "import palettable"'            these derivations will be built:
  /nix/store/7pynm2j0fznghcywh57002kgi4nqpyi0-python3-3.10.6-env.drv
building '/nix/store/7pynm2j0fznghcywh57002kgi4nqpyi0-python3-3.10.6-env.drv'...
created 217 symlinks in user environment
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/bmh1jngkjjj3j7bhfw4zg014v4ww1zkr-python3-3.10.6-env/lib/python3.10/site-packages/palettable/__init__.py", line 11, in <module>
    from . import colorbrewer
  File "/nix/store/bmh1jngkjjj3j7bhfw4zg014v4ww1zkr-python3-3.10.6-env/lib/python3.10/site-packages/palettable/colorbrewer/__init__.py", line 3, in <module>
    from .colorbrewer import *
  File "/nix/store/bmh1jngkjjj3j7bhfw4zg014v4ww1zkr-python3-3.10.6-env/lib/python3.10/site-packages/palettable/colorbrewer/colorbrewer.py", line 7, in <module>
    from pkg_resources import resource_string
ModuleNotFoundError: No module named 'pkg_resources'
```
### Expected behavior

Import without error

### Notify maintainers

@FRidh @PsyanticY

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
% nix-shell -p nix-info --run "nix-info -m" - system: `"x86_64-linux"` - host os: `Linux 5.17.9, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.337975.eabc3821918, nixos-unstable-22.11pre404572.a63021a330d, home-manager-21.05"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188919
