From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perceptualdiff broken on darwin
Date: Mon, 03 May 2021 02:39:48 +0000
Message-ID: <121550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121550
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`perceptualdiff` doesn't work on darwin since https://github.com/NixOS/nixpkgs/pull/92708.

**To Reproduce**
```
# checkout current master
$ git checkout d0dc38c19ff3e23c9fbad48939dbd1ba18267924
$ nix-env --file . --profile /nix/var/nix/profiles/per-user/uri/testing -iA perceptualdiff
$ /nix/var/nix/profiles/per-user/uri/testing/bin/perceptualdiff --help
dyld: Library not loaded: libfreeimage-3.19.0.dylib
  Referenced from: /nix/var/nix/profiles/per-user/uri/testing/bin/perceptualdiff
  Reason: image not found
fish: Job 1, '/nix/var/nix/profiles/per-user/…' terminated by signal SIGABRT (Abort)
```

**Expected behavior**
```
# checkout commit from before https://github.com/NixOS/nixpkgs/pull/92708
$ git checkout 569b841e4c260b5f34d5753db1c0a59cdbad4da8
$ nix-env --file . --profile /nix/var/nix/profiles/per-user/uri/testing -iA perceptualdiff
$ /nix/var/nix/profiles/per-user/uri/testing/bin/perceptualdiff --help
Usage: perceptualdiff image1 image2

Compares image1 and image2 using a perceptually based image metric.

Options:
  --verbose        Turn on verbose mode
  --fov deg        Field of view in degrees [0.1, 89.9] (default: 45.0)
  --threshold p    Number of pixels p below which differences are ignored
  --gamma g        Value to convert rgb into linear space (default: 2.2)
  --luminance l    White luminance (default: 100.0 cdm^-2)
  --luminanceonly  Only consider luminance; ignore chroma (color) in the
                   comparison
  --colorfactor    How much of color to use [0.0, 1.0] (default: 1.0)
  --downsample     How many powers of two to down sample the image
                   (default: 0)
  --scale          Scale images to match each other's dimensions
  --sum-errors     Print a sum of the luminance and color differences
  --output o       Write difference to the file o
  --version        Print version


OpenMP status: disabled
```

**Additional context**
Related issue: https://github.com/NixOS/nixpkgs/issues/120123 fixed in https://github.com/NixOS/nixpkgs/pull/120124. `perceptualdiff` passes on hydra on darwin because it has no self tests.

**Notify maintainers**
@veprbl @L-as @ricicle

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.3.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(uri): `"darwin, nixpkgs-21.05pre283770.f73da2880a9"`
 - nixpkgs: `/Users/uri/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121550
