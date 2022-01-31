From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mat2: nautilus-plugin not working
Date: Mon, 31 Jan 2022 11:58:39 +0000
Message-ID: <157514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157514
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When starting `nautilus`:
```
Using python version sys.version_info(major=3, minor=9, micro=6, releaselevel='final', serial=0)
Traceback (most recent call last):
  File "/run/current-system/sw/share/nautilus-python/extensions/mat2.py", line 27, in <module>
    from libmat2 import parser_factory
  File "/nix/store/7am33cqjj4zgmr9gbfiivqw27hldwhz6-python3.9-mat2-0.12.2/lib/python3.9/site-packages/libmat2/parser_factory.py", line 31, in <module>
    __load_all_parsers()
  File "/nix/store/7am33cqjj4zgmr9gbfiivqw27hldwhz6-python3.9-mat2-0.12.2/lib/python3.9/site-packages/libmat2/parser_factory.py", line 28, in __load_all_parsers
    importlib.import_module('.' + name, package='libmat2')
  File "/nix/store/2jk1l6lvp9hys6p7lnzhpxdx8hlrdv7q-python3-3.9.6-env/lib/python3.9/importlib/__init__.py", line 127, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "/nix/store/7am33cqjj4zgmr9gbfiivqw27hldwhz6-python3.9-mat2-0.12.2/lib/python3.9/site-packages/libmat2/audio.py", line 7, in <module>
    import mutagen
ModuleNotFoundError: No module named 'mutagen'
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. start nautilus on console

### Expected behavior
No error and the context-menu is shown

### Notify maintainers

@dotlambda
maybe @jtojnar could help?

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
  /nix/store/q6ayjwizl0xcbvknkcksy5g4n1ipa6b1-bash-interactive-5.1-p8-dev
copying path '/nix/store/q6ayjwizl0xcbvknkcksy5g4n1ipa6b1-bash-interactive-5.1-p8-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.2, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(felix): `""`
 - channels(root): `"nixos-21.11.335526.6c4b9f1a2fd, nixos-unstable-22.05pre343321.78cd22c1b86"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157514
