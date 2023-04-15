From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wlroots/gamescope
Date: Sat, 15 Apr 2023 19:16:11 +0000
Message-ID: <226328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226328
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build gamescope on nixos-unstable

### Build log
```
log here if short otherwise a link to a gist

@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/rn7bpkfhhs3dr53c0sf3h09xi4cjnzig-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/r6hzi00drkfvzf76yl7b3n8j7895jmdv-wlroots-39be67df4605adb15e4e1673a0e8820802aeefc1/lib --libexecdir=/nix/store/r6hzi00drkfvzf76yl7b3n8j7895jmdv-wlroots-39be67df4605adb15e4e1673a0e8820802aeefc1/libexec         --bindir=/nix/store/r6hzi00drkfvzf76yl7b3n8j7895jmdv-wlroots-39be67df4605adb15e4e1673a0e8820802aeefc1/bin --sbindir=/nix/store/r6hzi00drkfvzf76yl7b3n8j7895jmdv-wlroots-39be67df4605adb15e4e1673a0e8820802aeefc1/sbin         --includedir=/nix/store/r6hzi00drkfvzf76yl7b3n8j7895jmdv-wlroots-39be67df4605adb15e4e1673a0e8820802aeefc1/include         --mandir=/nix/store/r6hzi00drkfvzf76yl7b3n8j7895jmdv-wlroots-39be67df4605adb15e4e1673a0e8820802aeefc1/share/man --infodir=/nix/store/r6hzi00drkfvzf76yl7b3n8j7895jmdv-wlroots-39be67df4605adb15e4e1673a0e8820802aeefc1/share/info         --localedir=/nix/store/r6hzi00drkfvzf76yl7b3n8j7895jmdv-wlroots-39be67df4605adb15e4e1673a0e8820802aeefc1/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/r6hzi00drkfvzf76yl7b3n8j7895jmdv-wlroots-39be67df4605adb15e4e1673a0e8820802aeefc1  
[1mThe Meson build system[0m
Version: 1.0.0
Source dir: [1m/build/source[0m
Build dir: [1m/build/source/build[0m
Build type: [1mnative build[0m
Project name: [1mwlroots[0m
Project version: [1m0.17.0-dev[0m
C compiler for the host machine: [1mgcc[0m (gcc 12.2.0 "gcc (GCC) 12.2.0")
C linker for the host machine: [1mgcc[0m ld.bfd 2.40
Host machine cpu family: [1mx86_64[0m
Host machine cpu: [1mx86_64[0m
Compiler for C supports arguments -Wundef: [1;32mYES[0m 
Compiler for C supports arguments -Wlogical-op: [1;32mYES[0m 
Compiler for C supports arguments -Wmissing-include-dirs: [1;32mYES[0m 
Compiler for C supports arguments -Wold-style-definition: [1;32mYES[0m 
Compiler for C supports arguments -Wpointer-arith: [1;32mYES[0m 
Compiler for C supports arguments -Winit-self: [1;32mYES[0m 
Compiler for C supports arguments -Wstrict-prototypes: [1;32mYES[0m 
Compiler for C supports arguments -Wimplicit-fallthrough=2: [1;32mYES[0m 
Compiler for C supports arguments -Wendif-labels: [1;32mYES[0m 
Compiler for C supports arguments -Wstrict-aliasing=2: [1;32mYES[0m 
Compiler for C supports arguments -Woverflow: [1;32mYES[0m 
Compiler for C supports arguments -Wmissing-prototypes: [1;32mYES[0m 
Compiler for C supports arguments -Walloca: [1;32mYES[0m 
Compiler for C supports arguments -Wno-missing-braces: [1;32mYES[0m 
Compiler for C supports arguments -Wno-missing-field-initializers: [1;32mYES[0m 
Compiler for C supports arguments -Wno-unused-parameter: [1;32mYES[0m 
Compiler for C supports arguments -fmacro-prefix-map=/prefix/to/hide=: [1;32mYES[0m 
Found pkg-config: [1m/nix/store/liawqp5fjqna6gnrpp8rs3x1gfb5fxjj-pkg-config-wrapper-0.29.2/bin/pkg-config[0m (0.29.2)
Dependency [1mwayland-server[0m found: [1;31mNO[0m found [36m1.21.0[0m but need: [1m'>=1.22'[0m
Did not find CMake 'cmake'
Found CMake: [1;31mNO[0m
Run-time dependency [1mwayland-server[0m found: [1;31mNO[0m (tried pkgconfig and cmake)
Looking for a fallback subproject for the dependency [1mwayland-server[0m

meson.build:105:0: [1;31mERROR:[0m Neither a subproject directory nor a wayland.wrap file was found.

A full log can be found at [1m/build/source/build/meson-logs/meson-log.txt[0m

```
### Additional context

Building wlroots with nix build nixpkgs#wlroots seems to be working fine, which sounds to me like a package calls for an outdated version of wlroots? As I'm not yet well versed on Nix, I can't find which.

Edit: the wlroots failure seems like it's from gamescope

### Notify maintainers

@primeos
@synthetica

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.10, NixOS, 23.05 (Stoat), 23.05.20230411.3fb8eed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.14.1`
 - nixpkgs: `/nix/store/9lkm36ac7hfl7f9h2z9dj00mdh30mjhi-source`


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226328
