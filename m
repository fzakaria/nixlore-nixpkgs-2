From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fluidsynth: CMake config broken
Date: Mon, 10 Jul 2023 13:07:39 +0000
Message-ID: <242623.c1628925188@nixpkgs.nixlore.dev>
In-Reply-To: <242623@nixpkgs.nixlore.dev>
References: <242623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242623#issuecomment-1628925188
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can submit a proper fix.

[The code responsible for generating that CMake code](https://github.com/Kitware/CMake/blob/5709a7e572df220655659155d26b2f56cb97acf3/Source/cmExportInstallFileGenerator.cxx#L198-L254) is capable of hardcoding the used `CMAKE_INSTALL_PREFIX` instead of walking up the tree from `CMAKE_CURRENT_LIST_FILE`, but only if the export target gets installed to an absolute `DESTINATION`.

[The code that installs the export](https://github.com/FluidSynth/fluidsynth/blob/a85aa9811ca511809964fd55f692120baa362640/src/CMakeLists.txt#L527-L531) uses `DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/fluidsynth`.

And `CMAKE_INSTALL_LIBDIR` isn't absolute in `fluidsynth` anymore because of this workaround:
https://github.com/NixOS/nixpkgs/blob/e423abb13680d9f3671f20ceef9e849981972b9e/pkgs/applications/audio/fluidsynth/default.nix#L27-L28

Which works around [a bad `${CMAKE_INSTALL_PREFIX}/${CMAKE_INSTALL_LIBDIR}` concatenation](https://github.com/FluidSynth/fluidsynth/blob/a85aa9811ca511809964fd55f692120baa362640/CMakeLists.txt#L393-L396) in `fluidsynth`.

---

If we instead do
```nix
postPatch = ''
  substituteInPlace CMakeLists.txt \
    --replace "\''${CMAKE_INSTALL_PREFIX}/\''${CMAKE_INSTALL_LIBDIR}" "\''${CMAKE_INSTALL_FULL_LIBDIR}"
'';
```

(or even better, submit this fix upstream and `fetchpatch` it), then we should be good.
