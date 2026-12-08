From: "Sntx626" <Sntx626@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [26.11] Build failure: python3Packages.openexr
Date: Tue, 08 Dec 2026 15:30:27 +0000
Message-ID: <599382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599382
X-GitHub-Login: Sntx626
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208153027.h71OsS8W02ALx_xGitcpt5f72BMmwu5LfgTfEq024B0@z>

### Nixpkgs version

- Stable (26.11)

### Steps to reproduce

Set `services.immich.enable = true;`for a NixOS Configuration on the current nixpkgs 26.11 (c8885d2a398f53541d10ffc942829889bb43c941), since immich -> `immich-ml-3.4.2` -> `python3.14-pillow-jxl-plugin-1.3.8` -> `python3.14-openexr-3.5.4`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/356672896

### Relevant log output

```console
these 9 derivations will be built:
  /nix/store/jvmg4vw1qxs17g9pvylhryqvxn06hgiq-python3.14-openexr-3.5.4.drv
  /nix/store/44zmq7vdj69mxcmlrl8grxmglzpk6jnw-python3.14-pillow-jxl-plugin-1.3.8.drv
  /nix/store/p5n38wrwys5qs1wisrmcds3iadi0nvs7-immich-ml-3.4.2.drv
  /nix/store/fjwmr9ld3jh1dwi4dfsvvc4darsz7vg5-unit-immich-machine-learning.service.drv
  /nix/store/jgkcqdlrqfw75zrsw0hgj13g25g6fpdk-unit-immich-server.service.drv
  /nix/store/qky000s9xljr2q85bspd4z6kbzspwm7k-system-units.drv
  /nix/store/xbwfaacibp65jc8mbcw0dkpa12h3y3m3-etc.drv
  /nix/store/h24h041gdianf99zyl60hndlcw93nasg-activate.drv
  /nix/store/6c4r1rph24r2zy4ggw0s448s4vmhj0ab-nixos-system-fs-web-26.11.20261205.c8885d2.drv
python3.14-openexr-3.5.4> Sourcing python-remove-tests-dir-hook
python3.14-openexr-3.5.4> Sourcing python-catch-conflicts-hook.sh
python3.14-openexr-3.5.4> Sourcing python-remove-bin-bytecode-hook.sh
python3.14-openexr-3.5.4> Sourcing pypa-build-hook
python3.14-openexr-3.5.4> Using pypaBuildPhase
python3.14-openexr-3.5.4> Sourcing python-runtime-deps-check-hook
python3.14-openexr-3.5.4> Using pythonRuntimeDepsCheckHook
python3.14-openexr-3.5.4> Sourcing pypa-install-hook
python3.14-openexr-3.5.4> Using pypaInstallPhase
python3.14-openexr-3.5.4> Sourcing python-imports-check-hook.sh
python3.14-openexr-3.5.4> Using pythonImportsCheckPhase
python3.14-openexr-3.5.4> Sourcing python-metadata-check-hook.sh
python3.14-openexr-3.5.4> Using pythonMetadataCheckPhase
python3.14-openexr-3.5.4> Sourcing python-namespaces-hook
python3.14-openexr-3.5.4> Sourcing python-catch-conflicts-hook.sh
python3.14-openexr-3.5.4> Sourcing pytest-check-hook
python3.14-openexr-3.5.4> Using pytestCheckPhase
python3.14-openexr-3.5.4> Using checkPhaseThreadLimitHook
python3.14-openexr-3.5.4> Running phase: unpackPhase
python3.14-openexr-3.5.4> unpacking source archive /nix/store/25d00sb05dwl47a97xd40d14f8n0771n-source
python3.14-openexr-3.5.4> source root is source
python3.14-openexr-3.5.4> setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/website/tools.rst"
python3.14-openexr-3.5.4> Running phase: patchPhase
python3.14-openexr-3.5.4> Running phase: updateAutotoolsGnuConfigScriptsPhase
python3.14-openexr-3.5.4> Running phase: configurePhase
python3.14-openexr-3.5.4> no configure script, doing nothing
python3.14-openexr-3.5.4> Running phase: buildPhase
python3.14-openexr-3.5.4> Executing pypaBuildPhase
python3.14-openexr-3.5.4> Creating a wheel...
python3.14-openexr-3.5.4> pypa build flags: --no-isolation --outdir dist/ --wheel -Ccmake.args=-DOPENEXR_FORCE_INTERNAL_IMATH=OFF
python3.14-openexr-3.5.4> * Getting build dependencies for wheel...
python3.14-openexr-3.5.4> WARNING: Minimum CMake version set as 'CMakeLists.txt' is less than 3.15. This is not supported by scikit-build-core; set manually or increase to avoid this warning.
python3.14-openexr-3.5.4> 
python3.14-openexr-3.5.4> ERROR Unmet dependencies (checked against /nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/bin/python3.14):
python3.14-openexr-3.5.4> 	build>=1.6.1
python3.14-openexr-3.5.4> 		wanted: >=1.6.1
python3.14-openexr-3.5.4> 		found: 1.5.1
python3.14-openexr-3.5.4> 	scikit-build-core>=1.1.1
python3.14-openexr-3.5.4> 		wanted: >=1.1.1
python3.14-openexr-3.5.4> 		found: 1.0.2
error: build of '/nix/store/jvmg4vw1qxs17g9pvylhryqvxn06hgiq-python3.14-openexr-3.5.4.drv' on 'ssh-ng://builder@10.0.1.1' failed: builder for '/nix/store/jvmg4vw1qxs17g9pvylhryqvxn06hgiq-python3.14-openexr-3.5.4.drv' failed with exit code 1
error: builder for '/nix/store/jvmg4vw1qxs17g9pvylhryqvxn06hgiq-python3.14-openexr-3.5.4.drv' failed on remote builder
error: 1 dependencies of derivation '/nix/store/44zmq7vdj69mxcmlrl8grxmglzpk6jnw-python3.14-pillow-jxl-plugin-1.3.8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p5n38wrwys5qs1wisrmcds3iadi0nvs7-immich-ml-3.4.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fjwmr9ld3jh1dwi4dfsvvc4darsz7vg5-unit-immich-machine-learning.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qky000s9xljr2q85bspd4z6kbzspwm7k-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xbwfaacibp65jc8mbcw0dkpa12h3y3m3-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h24h041gdianf99zyl60hndlcw93nasg-activate.drv' failed to build
error: 2 dependencies of derivation '/nix/store/6c4r1rph24r2zy4ggw0s448s4vmhj0ab-nixos-system-fs-web-26.11.20261205.c8885d2.drv' failed to build
```

### Additional context

This also breaks `immich` and `immich-ml`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.66, NixOS, 26.11 (Zokor), 26.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: aarch64-linux, armv7l-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/lmbd/.config/nix/nix.conf:/nix/store/3mdcn83l1ym2nm2gl39qynpsijkma673-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/lmbd/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/lmbd/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/lmbd/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ii0lk8zs0fglgj2vmv3g0yl0cvmay6a6-lix-2.95.4/share`
 - nixpkgs: `/nix/store/8pzpdfjsqyh9scmnn2irimk7iyfig9sr-source`

### Notify maintainers

@paperdigits

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599382
