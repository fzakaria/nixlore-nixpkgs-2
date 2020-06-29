From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.opencv4 missing the UMat type
Date: Mon, 29 Jun 2020 21:50:32 +0000
Message-ID: <91791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91791
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When trying to access GPU acceleration from OpenCV's python bindings, the UMat type does not exist, even though OpenCV is clearly built with OpenCL support and the OpenCL runtime is detected correctly by `opencv_version --opencl`

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p python3 python3Packages.opencv4 --run python3`
2. `import cv2; help(cv2.UMat)`

**Expected behavior**
The documentation of the UMat class is displayed

**Actual behaviour**
`AttributeError: module 'cv2' has no attribute 'UMat'`

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.4, NixOS, 20.09pre231796.22a81aa5fc1 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.09pre231796.22a81aa5fc1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python3Packages.opencv4
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91791
