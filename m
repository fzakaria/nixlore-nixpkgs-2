From: "laikq" <laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: weechatScripts.weechat-matrix fails to build
Date: Fri, 30 Sep 2022 14:54:57 +0000
Message-ID: <193723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193723
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`nix build "nixpkgs#weechatScripts.weechat-matrix" fails with log output:

```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/cfah32drgklxdkxp66i6nvan2pirgy12-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/server_test.py
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/mg7g4jxnzwlzf0i5yd8zhc0rvc4aywgm-309.patch
patching file matrix/server.py
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "installPhase" }
installing
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
pythonOutputDistPhase
Executing pythonOutputDistPhase
mv: cannot stat 'dist': No such file or directory
```

### Steps To Reproduce
Run `nix build "nixpkgs#weechatScripts.weechat-matrix` on nixpkgs commit 8ba120420f.

### Notify maintainers
@tilpner @emilazy 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.68, NixOS, 22.05 (Quokka), 22.05.3373.13cbe534ebe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos-22.05, nixos-hardware, nixos-old-21.05, nixos-unstable, nixos-unstable-small"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193723
