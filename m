From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Thu, 07 Jul 2022 17:58:01 +0000
Message-ID: <177530.rc916144476@nixpkgs.nixlore.dev>
In-Reply-To: <177530.rc913686012@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev> <177530.rc913686012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#discussion_r916144476
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqtwebengine/6.x.nix b/pkgs/development/python-modules/pyqtwebengine/6.x.nix
> @@ -0,0 +1,86 @@
> [...]
> +    "PyQt6.QtWebEngineQuick"
> +    "PyQt6.QtWebEngineWidgets"
> +  ];
> +
> +  # help sip to import /build/PyQt6-6.3.0/project.py
> +  # to enable parallel configure + codegen
> +  enableParallelBuilding = true;
> +  configurePhase = ''

this breaks with the default configurePhase

&rarr; dontConfigure = true;
&rarr; preBuild = ''...

```
unpacking source archive /nix/store/l5na9fqi3ifw0azxz4n8471fw9raa40s-PyQt6-6.3.1.tar.gz
source root is PyQt6-6.3.1
setting SOURCE_DATE_EPOCH to timestamp 1655478746 of file PyQt6-6.3.1/PKG-INFO
patching sources
applying patch /nix/store/qcpr9jndwqk46csrn3jr4lnqn2v2y58c-pyqt6-fix-find-dbus-python.patch
patching file project.py
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF .....
CMake Error: The source directory "/build/PyQt6-6.3.1" does not appear to contain CMakeLists.txt.
```
