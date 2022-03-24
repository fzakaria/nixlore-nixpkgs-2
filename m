From: "williballenthin" <williballenthin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3*Packages.capstone fails to build on aarch64-darwin
Date: Thu, 24 Mar 2022 19:26:00 +0000
Message-ID: <165679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165679
X-GitHub-Login: williballenthin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `capstone` python package fails to build on aarch64-darwin with the error: 

```
ERROR: capstone-4.0.2-py3-none-macosx_10_6_arm64.whl is not a supported wheel on this platform.
```

### Steps To Reproduce
Steps to reproduce the behavior:

```console
❯ nix-shell -p python39Packages.capstone
this derivation will be built:
  /nix/store/4r8lmphcwcbza23zkn3qv27jhgb8i9mr-python3.9-capstone-4.0.2.drv
building '/nix/store/4r8lmphcwcbza23zkn3qv27jhgb8i9mr-python3.9-capstone-4.0.2.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
[...]
       > removing build/bdist.macosx-10.6-arm64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /private/tmp/nix-build-python3.9-capstone-4.0.2.drv-1/source/bindings/python/dist /private/tmp/nix-build-python3.9-capstone-4.0.2.drv-1/source/bindings/python
       > ERROR: capstone-4.0.2-py3-none-macosx_10_6_arm64.whl is not a supported wheel on this platform.
       For full logs, run 'nix log /nix/store/4r8lmphcwcbza23zkn3qv27jhgb8i9mr-python3.9-capstone-4.0.2.drv'.
```

### Expected behavior
Package builds.

### Notify maintainers
@bennofs @ris

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.4.0, macOS 12.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.7.0`
 - channels(user): `"home-manager, unstable"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165679
