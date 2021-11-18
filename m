From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: heisenbridge 1.6.0 fails to build: mautrix requirement not met
Date: Thu, 18 Nov 2021 17:04:45 +0000
Message-ID: <146503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146503
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The latest heisenbridge version doesn't build on nixpkgs-unstable (7fad01d9d5a3f82081c00fb57918d64145dc904c).

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build nixpkgs#heisenbridge`
2. build error:
```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/5jjr8kwr5wnzbzsq2hxd8s3lrm2pjb5k-heisenbridge-1.6.0.tar.gz
source root is heisenbridge-1.6.0
setting SOURCE_DATE_EPOCH to timestamp 1636684847 of file heisenbridge-1.6.0/setup.cfg
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
running gen_version
creating build
creating build/lib
creating build/lib/heisenbridge
copying heisenbridge/matrix.py -> build/lib/heisenbridge
copying heisenbridge/version.py -> build/lib/heisenbridge
copying heisenbridge/command_parse.py -> build/lib/heisenbridge
copying heisenbridge/appservice.py -> build/lib/heisenbridge
copying heisenbridge/irc.py -> build/lib/heisenbridge
copying heisenbridge/__init__.py -> build/lib/heisenbridge
copying heisenbridge/event_queue.py -> build/lib/heisenbridge
copying heisenbridge/parser.py -> build/lib/heisenbridge
copying heisenbridge/channel_room.py -> build/lib/heisenbridge
copying heisenbridge/identd.py -> build/lib/heisenbridge
copying heisenbridge/private_room.py -> build/lib/heisenbridge
copying heisenbridge/plumbed_room.py -> build/lib/heisenbridge
copying heisenbridge/__main__.py -> build/lib/heisenbridge
copying heisenbridge/room.py -> build/lib/heisenbridge
copying heisenbridge/control_room.py -> build/lib/heisenbridge
copying heisenbridge/network_room.py -> build/lib/heisenbridge
copying heisenbridge/version.txt -> build/lib/heisenbridge
installing to build/bdist.macosx-10.6-x86_64/wheel
running install
running install_lib
creating build/bdist.macosx-10.6-x86_64
creating build/bdist.macosx-10.6-x86_64/wheel
creating build/bdist.macosx-10.6-x86_64/wheel/heisenbridge
copying build/lib/heisenbridge/matrix.py -> build/bdist.macosx-10.6-x86_64/wheel/heisenbridge
copying build/lib/heisenbridge/version.py -> build/bdist.macosx-10.6-x86_64/wheel/heisenbridge
copying build/lib/heisenbridge/command_parse.py -> build/bdist.macosx-10.6-x86_64/wheel/heisenbridge
copying build/lib/heisenbridge/appservice.py -> build/bdist.macosx-10.6-x86_64/wheel/heisenbridge
copying build/lib/heisenbridge/irc.py -> build/bdist.macosx-10.6-x86_64/wheel/heisenbridge
copying build/lib/heisenbridge/__init__.py -> build/bdist.macosx-10.6-x86_64/wheel/heisenbridge
copying build/lib/heisenbridge/event_queue.py -> build/bdist.macosx-10.6-x86_64/wheel/heisenbridge
copying build/lib/heisenbridge/parser.py -> build/bdist.macosx-10.6-x86_64/wheel/heisenbridge
copying build/lib/heisenbridge/channel_room.py -> build/bdist.macosx-10.6-x86_64/wheel/heisenbridge
copying build/lib/heisenbridge/identd.py -> build/bdist.macosx-10.6-x86_64/wheel/heisenbridge
copying build/lib/heisenbridge/private_room.py -> build/bdist.macosx-10.6-x86_64/wheel/heisenbridge
copying build/lib/heisenbridge/version.txt -> build/bdist.macosx-10.6-x86_64/wheel/heisenbridge
copying build/lib/heisenbridge/plumbed_room.py -> build/bdist.macosx-10.6-x86_64/wheel/heisenbridge
copying build/lib/heisenbridge/__main__.py -> build/bdist.macosx-10.6-x86_64/wheel/heisenbridge
copying build/lib/heisenbridge/room.py -> build/bdist.macosx-10.6-x86_64/wheel/heisenbridge
copying build/lib/heisenbridge/control_room.py -> build/bdist.macosx-10.6-x86_64/wheel/heisenbridge
copying build/lib/heisenbridge/network_room.py -> build/bdist.macosx-10.6-x86_64/wheel/heisenbridge
running install_egg_info
running egg_info
writing heisenbridge.egg-info/PKG-INFO
writing dependency_links to heisenbridge.egg-info/dependency_links.txt
writing entry points to heisenbridge.egg-info/entry_points.txt
writing requirements to heisenbridge.egg-info/requires.txt
writing top-level names to heisenbridge.egg-info/top_level.txt
reading manifest file 'heisenbridge.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'heisenbridge.egg-info/SOURCES.txt'
Copying heisenbridge.egg-info to build/bdist.macosx-10.6-x86_64/wheel/heisenbridge-1.6.0-py3.9.egg-info
running install_scripts
creating build/bdist.macosx-10.6-x86_64/wheel/heisenbridge-1.6.0.dist-info/WHEEL
creating 'dist/heisenbridge-1.6.0-py3-none-any.whl' and adding 'build/bdist.macosx-10.6-x86_64/wheel' to it
adding 'heisenbridge/__init__.py'
adding 'heisenbridge/__main__.py'
adding 'heisenbridge/appservice.py'
adding 'heisenbridge/channel_room.py'
adding 'heisenbridge/command_parse.py'
adding 'heisenbridge/control_room.py'
adding 'heisenbridge/event_queue.py'
adding 'heisenbridge/identd.py'
adding 'heisenbridge/irc.py'
adding 'heisenbridge/matrix.py'
adding 'heisenbridge/network_room.py'
adding 'heisenbridge/parser.py'
adding 'heisenbridge/plumbed_room.py'
adding 'heisenbridge/private_room.py'
adding 'heisenbridge/room.py'
adding 'heisenbridge/version.py'
adding 'heisenbridge/version.txt'
adding 'heisenbridge-1.6.0.dist-info/LICENSE'
adding 'heisenbridge-1.6.0.dist-info/METADATA'
adding 'heisenbridge-1.6.0.dist-info/WHEEL'
adding 'heisenbridge-1.6.0.dist-info/entry_points.txt'
adding 'heisenbridge-1.6.0.dist-info/top_level.txt'
adding 'heisenbridge-1.6.0.dist-info/RECORD'
removing build/bdist.macosx-10.6-x86_64/wheel
Finished executing setuptoolsBuildPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/private/tmp/nix-build-python3.9-heisenbridge-1.6.0.drv-0/heisenbridge-1.6.0/dist /private/tmp/nix-build-python3.9-heisenbridge-1.6.0.drv-0/heisenbridge-1.6.0
Processing ./heisenbridge-1.6.0-py3-none-any.whl
Requirement already satisfied: aiohttp<3.8,>=3.6 in /nix/store/izxihg7j8cmix6n25rchlklp5v2qqjwn-python3.9-aiohttp-3.7.4.post0/lib/python3.9/site-packages (from heisenbridge==1.6.0) (3.7.4.post0)
Requirement already satisfied: pyyaml<5.5,>=5.3 in /nix/store/n4mp73cllb0p34wl9829f8x9inbc4f06-python3.9-PyYAML-5.4.1.1/lib/python3.9/site-packages (from heisenbridge==1.6.0) (5.4.1)
Requirement already satisfied: irc<20.0,>=19.0.0 in /nix/store/z2jv1b75li21bsih01mnzw70yfyv6qls-python3.9-irc-19.0.1/lib/python3.9/site-packages (from heisenbridge==1.6.0) (19.0.1)
Requirement already satisfied: python-socks[asyncio]>=1.2.4 in /nix/store/bjvk0jajaljdnxrnf9b55lz70ivgijv1-python3.9-python-socks-1.2.4/lib/python3.9/site-packages (from heisenbridge==1.6.0) (1.2.4)
[31mERROR: Could not find a version that satisfies the requirement mautrix<0.11,>=0.10.5 (from heisenbridge) (from versions: none)[0m
[31mERROR: No matching distribution found for mautrix<0.11,>=0.10.5[0m
```
This repro's on darwin and on linux, using this nixpkgs revision.

### Additional context

I believe this may be due to #145757, where mautrix was bumped to version 0.11.3, but heisenbridge requires 0.10.x.

### Expected behavior

build success.

### Notify maintainers

@sumnerevans

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.1.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixpkgs-21.11pre320922.ee084c02040"`
 - channels(asf): `"darwin"`
 - nixpkgs: `/nix/store/pjs5yar0i7nf59zv16vng6ayg3amm3zw-source
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146503
