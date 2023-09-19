From: "netthier" <netthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: azure-cli
Date: Tue, 19 Sep 2023 10:47:49 +0000
Message-ID: <256050.c1725265950@nixpkgs.nixlore.dev>
In-Reply-To: <256050@nixpkgs.nixlore.dev>
References: <256050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256050#issuecomment-1725265950
X-GitHub-Login: netthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also experiencing this on unstable NixOS:
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.52, NixOS, 23.11 (Tapir), 23.11pre525725.f2ea252d23eb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"home-manager-23.05.tar.gz, nixos, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
$ sudo nix-channel --list
home-manager https://github.com/nix-community/home-manager/archive/release-23.05.tar.gz
nixos https://nixos.org/channels/nixos-unstable
nixos-unstable https://nixos.org/channels/nixos-unstable
$ sudo nix-channel --update
unpacking channels...
$ sudo nix-shell -p azure-cli
[...]
Check whether the following modules can be imported: fabric
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: azure.mgmt.maps
Traceback (most recent call last):
  File "/nix/store/14zdvn6s5qbgw4agza6a8sx4y4lfgbg1-python3.10-fabric-3.0.0/lib/python3.10/site-packages/fabric/connection.py", line 7, in <module>
    from invoke.vendor.decorator import decorator
ModuleNotFoundError: No module named 'invoke.vendor.decorator'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/lx8vhp4fxclp494svlfis3sb2g8z4l9h-python3-3.10.12/lib/python3.10/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1006, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 688, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 883, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/nix/store/14zdvn6s5qbgw4agza6a8sx4y4lfgbg1-python3.10-fabric-3.0.0/lib/python3.10/site-packages/fabric/__init__.py", line 3, in <module>
    from .connection import Config, Connection
  File "/nix/store/14zdvn6s5qbgw4agza6a8sx4y4lfgbg1-python3.10-fabric-3.0.0/lib/python3.10/site-packages/fabric/connection.py", line 9, in <module>
    from decorator import decorator
ModuleNotFoundError: No module named 'decorator'
error: builder for '/nix/store/17x6f4mz90hdj3gyhwy5q2i0qbs44rrw-python3.10-fabric-3.0.0.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/vsq7ia5gypjszndxlfgs4swv6c65sccr-python3.10-azure-cli-2.52.0.drv' failed to build
```
