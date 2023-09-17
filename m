From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `python-matter-server` missing runtime dependencies in nixpkgs-unstable.
Date: Sun, 17 Sep 2023 22:58:15 +0000
Message-ID: <255774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255774
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I would like to run home-assistant with the matter integration. I am unable to do so, since `python-matter-server`'s `matter-server` fails with the following error due to missing dependencies:
```
$ env NIXPKGS_ALLOW_INSECURE=1 nix shell nixpkgs#python-matter-server --impure
$ matter-server
Traceback (most recent call last):
  File "/nix/store/pjabn599v4wksg4gfl5zwr659bpz88ch-python3.10-python-matter-server-3.7.0/bin/.matter-server-wrapped", line 6, in <module>
    from matter_server.server.__main__ import main
  File "/nix/store/pjabn599v4wksg4gfl5zwr659bpz88ch-python3.10-python-matter-server-3.7.0/lib/python3.10/site-packages/matter_server/server/__init__.py", line 3, in <module>
    from .server import MatterServer
  File "/nix/store/pjabn599v4wksg4gfl5zwr659bpz88ch-python3.10-python-matter-server-3.7.0/lib/python3.10/site-packages/matter_server/server/server.py", line 23, in <module>
    from ..server.client_handler import WebsocketClientHandler
  File "/nix/store/pjabn599v4wksg4gfl5zwr659bpz88ch-python3.10-python-matter-server-3.7.0/lib/python3.10/site-packages/matter_server/server/client_handler.py", line 12, in <module>
    from chip.exceptions import ChipStackError
ModuleNotFoundError: No module named 'chip.exceptions'
```
(Note that `home-assistant-chip-core` depends on `openssl_1_1`, which is end-of-life, and is another sign this may not be the right dependency for matter's `matter` integration)

### Steps To Reproduce

Steps to reproduce the behavior:

With nixpkgs-unstable:

1. Run `env NIXPKGS_ALLOW_INSECURE=1 nix shell nixpkgs#python-matter-server --impure`
2. Run `matter-server`
3. See error message.

Confirmed on x86_64 and aarch64.

### Expected behavior

I expect the matter server to run and expose an interface on port 5580.

### Additional context

I did some investigation into the issue.

* The package at issue appears to be [`home-assistant-chip-core`](https://github.com/NixOS/nixpkgs/blob/fdebb755af09943202242371f0e5a79b6c7332c5/pkgs/development/python-modules/home-assistant-chip-core/default.nix#L4), which indicates its homepage is https://github.com/home-assistant-libs/chip-wheels, which is just a collection of patches for https://github.com/project-chip/connectedhomeip. I tried applying these patches to a clean checkout of connectedhomeip, but it appears like all of them are included upstream as of the latest master
* `home-assistant-chip-core` is simply fetched from PyPI, and the upstream package is lacking the same files.
* I think the solution is to build the Python controller [in the connectedhomeip monorepo](https://github.com/project-chip/connectedhomeip/blob/master/docs/guides/python_chip_controller_building.md), but my knowledge of this project is limited, and it appears to use some non-nix-y things in its build script (like fetching its own dependencies from PyPI).
* I also do not know what commit of connectedhomeip would be the right commit to build from.

### Notify maintainers

@Mic92
@globin

(There's other maintainers "fab" and "hexa" listed in the home-assistant team, but neither of them appeared to be a part of the nix org)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

I use flakes for my config. My current flake is built off of nixpkgs rev `ace5093e36ab1e95cb9463863491bee90d5a4183`
```console
[user@system:~]$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.15, NixOS, 23.11 (Tapir), 23.11.20230915.ace5093`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(matth): `"nixpkgs-22.11"`
 - channels(root): `""`
 - nixpkgs: `not found`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255774
