From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.wxPython=5F4=5F0,_python3Packag?= =?utf-8?q?es.wxPython=5F4=5F1:_add_numpy=E2=80=A6?=
Date: Tue, 22 Jun 2021 08:11:29 +0000
Message-ID: <127768.c865698484@nixpkgs.nixlore.dev>
In-Reply-To: <127768@nixpkgs.nixlore.dev>
References: <127768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127768#issuecomment-865698484
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Searching nixpkgs for mentions of `wxPython_4` yields:
```
$ grep -ir wxpython_4
development/python-modules/humblewx/default.nix:, wxPython_4_0
development/python-modules/humblewx/default.nix:  # timeline is not compatible with wxPython_4_1. reported upstream
development/python-modules/humblewx/default.nix:  propagatedBuildInputs = [ wxPython_4_0 ];
top-level/python-packages.nix:  wxPython_4_0 = callPackage ../development/python-modules/wxPython/4.0.nix {
top-level/python-packages.nix:  wxPython_4_1 = callPackage ../development/python-modules/wxPython/4.1.nix {
applications/office/timeline/default.nix:    wxPython_4_0 # not compatible with wxPython_4_1. reported upstream https://github.com/wxWidgets/Phoenix/issues/1956
applications/science/electronics/kicad/default.nix:    then python.pkgs.wxPython_4_0
applications/science/electronics/kicad/default.nix:    else python.pkgs.wxPython_4_1;
applications/science/electronics/kicad/default.nix:    # and wxPython_4_0 does not account for this
applications/science/electronics/kicad/default.nix:    # seems like more trouble than fixing wxPython_4_0 would be
applications/science/robotics/mavproxy/default.nix:, setuptools, wxPython_4_0, billiard, gnureadline }:
applications/science/robotics/mavproxy/default.nix:    wxPython_4_0
applications/radio/quisk/default.nix:, fftw, alsa-lib, pulseaudio, wxPython_4_0 }:
applications/radio/quisk/default.nix:  propagatedBuildInputs = [ wxPython_4_0 ];
applications/misc/playonlinux/default.nix:    wxPython_4_1
applications/misc/printrun/default.nix:    appdirs cython dbus-python numpy six wxPython_4_0 psutil pyglet pyopengl pyserial
```

Most of these don't have both `numpy` and `pillow`, what gives? (perhaps pulled in already by other deps?)
