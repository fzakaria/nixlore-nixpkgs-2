From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Thu, 15 Oct 2020 22:09:56 +0000
Message-ID: <100120.rc505892784@nixpkgs.nixlore.dev>
In-Reply-To: <100120.rc505867716@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev> <100120.rc505867716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#discussion_r505892784
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17911,6 +17911,8 @@ in
>  
>      cpupower = callPackage ../os-specific/linux/cpupower { };
>  
> +    cpupower-gui = callPackage ../os-specific/linux/cpupower/gui.nix { };

I don't understand the difference here. If I include this change nix tries to use ninja and the build fails.

```
these derivations will be built:
  /nix/store/n2b4vvmpxjl9l812rjj68wfdx2xna2k7-cpupower-gui-0.9.1.drv
building '/nix/store/n2b4vvmpxjl9l812rjj68wfdx2xna2k7-cpupower-gui-0.9.1.drv'...
Sourcing python-recompile-bytecode-hook.sh
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
unpacking sources
unpacking source archive /nix/store/mrx9myqa90kqpzdhfi7ac2bn1w7zcdf7-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/screenshots/screen_marks_prof.png
patching sources
configuring
patching script interpreter paths in build-aux/meson/postinstall.py
build-aux/meson/postinstall.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/z65l1jqvxa58zzwwa3bvglb6asj4y8cv-python3-3.8.5/bin/python3"
no configure script, doing nothing
building
build flags: -j3 -l3
ninja: error: loading 'build.ninja': No such file or directory
builder for '/nix/store/n2b4vvmpxjl9l812rjj68wfdx2xna2k7-cpupower-gui-0.9.1.drv' failed with exit code 1
error: build of '/nix/store/n2b4vvmpxjl9l812rjj68wfdx2xna2k7-cpupower-gui-0.9.1.drv' failed
```
