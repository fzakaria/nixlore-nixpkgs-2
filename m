From: "TheSirC" <TheSirC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaycal: init at 3.9.10
Date: Mon, 29 Aug 2022 14:36:51 +0000
Message-ID: <187303.c1230401350@nixpkgs.nixlore.dev>
In-Reply-To: <187303@nixpkgs.nixlore.dev>
References: <187303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187303#issuecomment-1230401350
X-GitHub-Login: TheSirC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my side this draft fails with :
```
    > Executing pipInstallPhase
       > /build/DisplayCAL-3.9.7/dist /build/DisplayCAL-3.9.7
       > Processing ./DisplayCAL-3.9.7-cp310-cp310-linux_x86_64.whl
       > Requirement already satisfied: zeroconf in /nix/store/vz2q3nqgy62jyq0y9arsb2y93pflmwbr-python3.10-zeroconf-0.38.7/lib/python3.10/site-packages (from DisplayCAL==3.9.7) (0.38.7)
       > Requirement already satisfied: numpy in /nix/store/pvl8s3qnppciv9a8z5jh50w32hgbsx0c-python3.10-numpy-1.21.6/lib/python3.10/site-packages (from DisplayCAL==3.9.7) (1.21.6)
       > Requirement already satisfied: Send2Trash in /nix/store/y9dyvhvx6c54bci1m2882sck8a7ngijf-python3.10-Send2Trash-1.8.1b0/lib/python3.10/site-packages (from DisplayCAL==3.9.7) (1.8.1b0)
       > ERROR: Could not find a version that satisfies the requirement dbus-python (from displaycal) (from versions: none)
       > ERROR: No matching distribution found for dbus-python
```
when building the derivation file (here-called displaycal.nix) like this `nix-build -E "with import <nixpkgs> {}; callPackage ./displaycal.nix { inherit (pkgs.python310Packages) PyChromecast build buildPythonApplication certifi dbus-python distro fetchPypi send2trash wxPython_4_1; }"`

I am most likely doing something wrong
