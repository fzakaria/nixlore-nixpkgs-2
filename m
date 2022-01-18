From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opencv4: fix installation metadata
Date: Tue, 18 Jan 2022 02:14:14 +0000
Message-ID: <153373.c1015010265@nixpkgs.nixlore.dev>
In-Reply-To: <153373@nixpkgs.nixlore.dev>
References: <153373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153373#issuecomment-1015010265
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would this allow discarding all the scattered patches that remove `opencv-python` from requirements?

```bash
$ ag opencv-python
pkgs/applications/science/robotics/mavproxy/default.nix
15:      --replace "opencv-python" ""

pkgs/applications/video/manim/remove-dependency-constraints.patch
13:-opencv-python==3.4.2.17

pkgs/servers/home-assistant/component-packages.nix
612:    "opencv" = ps: with ps; [ numpy ]; # missing inputs: opencv-python-headless

pkgs/development/python-modules/baselines/default.nix
46:    # in nixos anyways. Since opencv-python is not currently packaged, we
48:    sed -ie '/opencv-python/d' setup.py

pkgs/development/python-modules/imagecorruptions/default.nix
20:      --replace "'opencv-python >= 3.4.5'," ""

pkgs/development/python-modules/imantics/default.nix
32:      --replace "'opencv-python>=3'," ""

pkgs/development/python-modules/imgaug/default.nix
28:      --replace "opencv-python-headless" ""
30:      --replace "opencv-python-headless" ""
```

EDIT: Unfortunately not. Most packages declare a requirement of `opencv-python` and this so far ships `opencv`
