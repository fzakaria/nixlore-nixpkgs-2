From: "collinarnett" <collinarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser.aarch64-linux broken due to pyqt5 not building the correct wheel
Date: Thu, 10 Mar 2022 18:31:22 +0000
Message-ID: <163589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163589
X-GitHub-Login: collinarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[qutebrowser.aarch64-linux](https://hydra.nixos.org/job/nixpkgs/trunk/qutebrowser.aarch64-linux) is currently broken on hydra because of [python39Packages.pyqt5.aarch64-linux](https://hydra.nixos.org/job/nixpkgs/python-updates/python39Packages.pyqt5.aarch64-linux) 

### Steps To Reproduce
Steps to reproduce the behavior:
1. https://hydra.nixos.org/build/168939903/nixlog/1 - Leads to...
```
Successfully built PyQt5
Finished creating a wheel...
Finished executing pipBuildPhase
glibPreInstallPhase
glibPreInstallPhase
installing
Executing pipInstallPhase
/build/PyQt5-5.15.4/dist /build/PyQt5-5.15.4
ERROR: PyQt5-5.15.4-cp36-abi3-manylinux1_aarch64.whl is not a supported wheel on this platform.
```
### Expected behavior
PyQt5 should build the python3.9 version of the wheel. It is currently building the python3.6 version.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I'm not sure if this is an upstream issue or part of the derivation.

### Notify maintainers
@svanderburg

### Metadata
First known broken build of qutebrowser.
https://hydra.nixos.org/build/163538155

Which points to broken pyqt build.
https://hydra.nixos.org/build/160964258

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163589
