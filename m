From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: makeBinaryWrapper: link failed with musl
Date: Wed, 03 May 2023 03:15:54 +0000
Message-ID: <229583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229583
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If building a package with both `musl` and `makeBinaryWrapper`, when linker is linking the binary wrapper, it reports a linker error.

### Steps To Reproduce
Build the following package:
```nix
{ stdenv, makeBinaryWrapper, musl }:
stdenv.mkDerivation {
  name = "foo";
  dontUnpack = true;
  buildInputs = [ musl ];
  nativeBuildInputs = [ makeBinaryWrapper ];
  installPhase = ''
    mkdir -p $out/bin
    touch $out/bin/hello
    chmod +x $out/bin/hello

    wrapProgram $out/bin/hello --prefix A : B
  '';
}
```
It reports the error:
```
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
no Makefile or custom buildPhase, doing nothing
@nix { "action": "setPhase", "phase": "installPhase" }
installing
/nix/store/ybw485608d7f1yv1v071j2052q64mvla-binutils-2.40/bin/ld: /build/ccDsNzQG.o: in function `set_env_prefix':
<stdin>:(.text+0x4a): undefined reference to `__asprintf_chk'
collect2: error: ld returned 1 exit status
```
Without musl everything just works as expected.

### Expected behavior
The package should be built successfully.

### Additional context
I am not sure how the linker error actually occurs. Maybe the wrapper is compiled with glib but linked with musl, resulting in missing symbol in `asprintf`.

### Notify maintainers

@ncfavier @bergkvist

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.13, NixOS, 23.05 (Stoat), 23.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.14.1`
 - channels(root): `""`
 - channels(sharzy): `""`
 - nixpkgs: `/nix/store/15sa051fs1iq3vymyb8076l9fy3mwj3x-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229583
