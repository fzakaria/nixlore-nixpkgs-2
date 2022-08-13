From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pyqt5 build on darwin-aarch64
Date: Sat, 13 Aug 2022 19:59:39 +0000
Message-ID: <186489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186489
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Get an computer with M1 or M1 Pro processor running macOS 12.1 (21C52).
2. Clone and checkout nixpkgs repo: `git clone https://github.com/NixOS/nixpkgs.git`
3. Try to build qt515.qtbase: `python3Packages.pyqt5`
4. Get an error when pip installs wheel.

### Build log
```shell
$ nix-build . -A python3Packages.pyqt5
...
Successfully built PyQt5
Finished creating a wheel...
Finished executing pipBuildPhase
buildPhase completed in 14 minutes 34 seconds
installing
Executing pipInstallPhase
/private/tmp/nix-build-python3.10-PyQt5-5.15.7.drv-1/PyQt5-5.15.7/dist /private/tmp/nix-build-python3.10-PyQt5-5.15.7.drv-1/PyQt5-5.15.7
ERROR: PyQt5-5.15.7-cp37-abi3-macosx_10_13_arm64.whl is not a supported wheel on this platform.
...
```

### Additional context
The main issue is name of the wheel `PyQt5-5.15.7-cp37-abi3-macosx_10_13_arm64.whl` which is not supported (?) by pip:
```shell
$ nix-shell -p python3Packages.pip --run "pip debug --verbose"
...
Compatible tags: 404
...
  cp37-abi3-macosx_12_0_arm64
  cp37-abi3-macosx_12_0_universal2
  cp37-abi3-macosx_11_0_arm64
  cp37-abi3-macosx_11_0_universal2
  cp37-abi3-macosx_10_16_universal2
  cp37-abi3-macosx_10_15_universal2
  cp37-abi3-macosx_10_14_universal2
  cp37-abi3-macosx_10_13_universal2
  cp37-abi3-macosx_10_12_universal2
  cp37-abi3-macosx_10_11_universal2
  cp37-abi3-macosx_10_10_universal2
  cp37-abi3-macosx_10_9_universal2
  cp37-abi3-macosx_10_8_universal2
  cp37-abi3-macosx_10_7_universal2
  cp37-abi3-macosx_10_6_universal2
  cp37-abi3-macosx_10_5_universal2
  cp37-abi3-macosx_10_4_universal2
...
```
Here what I discovered for now:
1. min macos sdk set by pyqt-builder (based on Qt version) is 10.13: https://www.riverbankcomputing.com/hg/PyQt-builder/file/068a418ac90b/pyqtbuild/builder.py#l127
2. this min macos sdk is passed to the sip, and sip using platform tag `macosx-11.0-arm64` calculate `macosx_10_13_arm64` as final target platform tag: https://www.riverbankcomputing.com/hg/sip/file/a3c9672f761a/sipbuild/project.py#l335. 
3. this platform tag with project name, Python version and ABI lead to `PyQt5-5.15.7-cp37-abi3-macosx_10_13_arm64.whl` wheel name as `python -m pip wheel ...` output.
4. but pip expects `universal2` arch for SDK version 10.13: https://github.com/pypa/pip/blob/dec279ecdf8fd2b0f984dd213198635fdbe320c7/src/pip/_vendor/packaging/tags.py#L313-L414

First I thought that issue in sip (since it generates tag incompatible with pip), but same sources without significant patches works on Homebrew and I don't understand why. That would be great if someone who understands how it should work help me with debug.

### Notify maintainers
@sander

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.2.0, macOS 12.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixpkgs"`
 - channels(zaripov-kamil): `"darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186489
