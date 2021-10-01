From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cpython: 3.9.6 -> 3.9.7; 3.8.11 -> 3.8.12; 3.7.11-> 3.7.12; 3.6.14 -> 3.6.15; 3.10.0-rc1 -> 3.10.0
Date: Fri, 01 Oct 2021 15:41:02 +0000
Message-ID: <136254.c932339449@nixpkgs.nixlore.dev>
In-Reply-To: <136254@nixpkgs.nixlore.dev>
References: <136254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136254#issuecomment-932339449
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working on removing Python 3.6 now, since we are nearing the release (8 weeks).

```
pkgs/top-level/all-packages.nix
19735-  doh-proxy = callPackage ../servers/dns/doh-proxy {
19736:    python3Packages = python36Packages;
--
25220-    # see https://github.com/NixOS/nixpkgs/issues/60498
25221:    python3Packages = python36Packages;
--
30589-  caffe2 = callPackage ../development/libraries/science/math/caffe2 (rec {
30590:    inherit (python36Packages) python future six numpy pydot;
30591-    protobuf = protobuf3_1;
30592:    python-protobuf = python36Packages.protobuf.override { inherit protobuf; };

pkgs/applications/misc/plover/default.nix
1:{ lib, fetchurl, python27Packages, python36Packages, wmctrl,
--
26-
27:  dev = with python36Packages; mkDerivationWith buildPythonPackage rec {

pkgs/applications/misc/multibootusb/default.nix
2-  coreutils, gnugrep, which, gnused, e2fsprogs, autoPatchelfHook, gptfdisk,
3:  python36Packages, qt5, runtimeShell, lib, util-linux, wrapQtAppsHook }:
--
15-
16:python36Packages.buildPythonApplication rec {
--
44-    libxcb
45:    python36Packages.python
--
61-  pythonPath = [
62:    python36Packages.dbus-python
63:    python36Packages.pyqt5
64:    python36Packages.pytest-shutil
65:    python36Packages.pyudev
66:    python36Packages.six
--
97-      # Then, add the installed scripts/ directory to the python path
98:      --prefix "PYTHONPATH" ":" "$out/lib/${python36Packages.python.libPrefix}/site-packages"
```

Wondering if these will cause eval errors. Multibootusb is marked as broken and plover requires python2Packages.pillow, which is marked as insecure.
