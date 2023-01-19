From: "Zaechus" <Zaechus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: msbuild fails in custom derivation with fontconfig and CSC errors
Date: Thu, 19 Jan 2023 22:52:12 +0000
Message-ID: <211666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211666
X-GitHub-Login: Zaechus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Here is my default.nix for [UltimateDoomBuilder](https://github.com/jewalky/UltimateDoomBuilder):
```nix
{ stdenv
, fetchFromGitHub
, msbuild
, libGL
, libX11
, mono
}:

stdenv.mkDerivation rec {
  pname = "UltimateDoomBuilder";
  version = "3.0.0.3274";
  src = fetchFromGitHub {
    owner = "jewalky";
    repo = pname;
    rev = "eb974fcaf08d54c20ddc697d04f4eca84e805016";
    hash = "sha256-vl3w1q5ssOPpPxkwmq4hKgJkA7oe8W53IYXrN4ezX7c=";
  };
  nativeBuildInputs = [
    msbuild
  ];
  buildInputs = [
    libGL
    libX11
    mono
  ];
  installPhase = ''
    mkdir -p $out/bin
    mkdir -p $out/opt
    cp -r Build $out/opt/UltimateDoomBuilder
    substituteInPlace $out/opt/UltimateDoomBuilder/builder --replace mono ${mono}/bin/mono
    substituteInPlace $out/opt/UltimateDoomBuilder/builder --replace Builder.exe $out/opt/UltimateDoomBuilder/Builder.exe
    ln -sf $out/opt/UltimateDoomBuilder/builder $out/bin/builder
  '';
}
```
2. (add to system configuration as a custom package)
3. `sudo nixos-rebuild switch`

### Build log
```console
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/d9fxdif7jgd45rdmv9kj7ffj7lkgjcjm-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: SHELL=/nix/store/pj1hnyxhcsw1krmhnbb9rjvqssbzliw8-bash-5.2-p15/bin/bash
msbuild /nologo /verbosity:minimal -p:Configuration=Release BuilderMono.sln
Fontconfig error: Cannot load default config file: No such file: (null)
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
CSC : error CS1504: Source file '/build/source/Source/Core/Geometry/Vector2D.cs' could not be opened -- GetCPInfoExW assembly:<unknown assembly> type:<unknown type> member:(null) [/build/source/Source/Core/Builde>
CSC : error CS1504: Source file '/build/source/Source/Core/Controls/MultiSelectTreeview.cs' could not be opened -- GetCPInfoExW assembly:<unknown assembly> type:<unknown type> member:(null) [/build/source/Source/>
CSC : error CS1504: Source file '/build/source/Source/Core/Windows/ResourceOptionsForm.cs' could not be opened -- GetCPInfoExW assembly:<unknown assembly> type:<unknown type> member:(null) [/build/source/Source/C>
make: *** [Makefile:14: builder] Error 1
```
### Additional context
This worked fine previously and still builds manually.

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.86, NixOS, 23.05 (Stoat), 23.05.20230131.e1e1b19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos-22.05"`
 - channels(zaechus): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211666
