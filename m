From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] or-tools: enable cross-compilation
Date: Thu, 27 Apr 2023 22:12:02 +0000
Message-ID: <205199.c1526602718@nixpkgs.nixlore.dev>
In-Reply-To: <205199@nixpkgs.nixlore.dev>
References: <205199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205199#issuecomment-1526602718
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected a failure to import the esphome component in home-assistant to [`4039dbd` (#205199)](https://github.com/NixOS/nixpkgs/pull/205199/commits/4039dbd3ddbad55734d98430a581c91506587cd7).
```
2023-04-27 15:14:36.988 ERROR (MainThread) [homeassistant.config_entries] Error occurred loading flow for integration esphome: No module named 'google'
2023-04-27 15:14:36.988 ERROR (MainThread) [homeassistant] Error doing job: Task exception was never retrieved
Traceback (most recent call last):
  File "/nix/store/ad6hqr3bb565fag2a6h5hfniybpxab40-homeassistant-2023.4.6/lib/python3.10/site-packages/homeassistant/config_entries.py", line 2042, in _load_integration
    integration.get_platform("config_flow")
  File "/nix/store/ad6hqr3bb565fag2a6h5hfniybpxab40-homeassistant-2023.4.6/lib/python3.10/site-packages/homeassistant/loader.py", line 779, in get_platform
    cache[full_name] = self._import_platform(platform_name)
  File "/nix/store/ad6hqr3bb565fag2a6h5hfniybpxab40-homeassistant-2023.4.6/lib/python3.10/site-packages/homeassistant/loader.py", line 796, in _import_platform
    return importlib.import_module(f"{self.pkg_path}.{platform_name}")
  File "/nix/store/412d25bdawy2idxfpnis8vjcm8cz2ag7-python3-3.10.11/lib/python3.10/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
  File "<frozen importlib._bootstrap>", line 992, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1006, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 688, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 883, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/nix/store/ad6hqr3bb565fag2a6h5hfniybpxab40-homeassistant-2023.4.6/lib/python3.10/site-packages/homeassistant/components/esphome/__init__.py", line 10, in <module>
    from aioesphomeapi import (
  File "/nix/store/5agw8sbr6830qijn0bwvlfl76czvm4bl-python3.10-aioesphomeapi-13.7.2/lib/python3.10/site-packages/aioesphomeapi/__init__.py", line 3, in <module>
    from .client import APIClient
  File "/nix/store/5agw8sbr6830qijn0bwvlfl76czvm4bl-python3.10-aioesphomeapi-13.7.2/lib/python3.10/site-packages/aioesphomeapi/client.py", line 18, in <module>
    from google.protobuf import message
ModuleNotFoundError: No module named 'google'
```
The default output does not propagate dependencies anymore.
```diff
< nix-support/
< nix-support/propagated-build-inputs
< nix-support/propagated-native-build-inputs
```
The home-assistant package uses `makePythonPath` to construct an environment and that breaks. When I pass `aioesphomeapi` into `propagatedBuildInputs` that fixes it, but is just a workaround. Given the huge number of python dependencies that home-assistant has, we cannot rebuild everytime the selection of optional dependencies change.
