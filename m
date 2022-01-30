From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.opencv should also export the wrapper packages
Date: Sun, 30 Jan 2022 14:18:54 +0000
Message-ID: <157397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157397
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`python3Packages.opencv` only exports the `opencv` package.
However many python packages depend on the prebuilt `opencv-python`(https://pypi.org/project/opencv-python/) or `opencv-python-headless`(https://pypi.org/project/opencv-python-headless/) pip package, as they are a drop in replacement for each other.
Also if opencv is built with the contrib extensions `opencv-contrib-python`(https://pypi.org/project/opencv-contrib-python/) should be exposed too.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to package a python package depending on `opencv-python` like `medialib`
2. Add `opencv` to `propagatedBuildInputs`
3. Build it

### Expected behavior
Build succeeds without problems

### Additional context
I've encountered this while trying to build https://github.com/NixOS/nixpkgs/pull/153255
The suggested workaround of patching the dependant packages by removing the `opencv-python` dependency would not work if we source the package from a wheel for example.

It also duplicate works that should be done only in one place

### Notify maintainers
@jonringer @mdaiter @basvandijk 
### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.2, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - nixpkgs: `/nix/store/8jc465d8r1mrjxb7j6wx7qc7d95frv0k-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157397
