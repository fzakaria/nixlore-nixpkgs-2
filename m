From: "yokodake" <yokodake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discord can't find shared libraries (on master)
Date: Tue, 25 May 2021 11:49:48 +0000
Message-ID: <124368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124368
X-GitHub-Login: yokodake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If I start Discord, it can't find libffmpeg:
```
$ Discord
/home/user/.nix-profile/bin/Discord: error while loading shared libraries: libffmpeg.so: cannot open shared object file: No such file or directory
```
I found this issue #104340, and tried to set the LD_LIBRARY_PATH like mentioned:
```
$ LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$(dirname $(which Discord))/../opt/Discord/ Discord
/home/user/.nix-profile/bin/Discord: error while loading shared libraries: libdrm.so.2: cannot open shared object file: No such file or directory
```
but it then can't find libdrm.
Not sure what I have to do after that...

`readelf -d /path/to/disord-0.0.15/opt/Discord/.Discord-wrapped`
shows that no RUNPATH is set.

  and here is the result of `nix-build . -A discord --check`. not sure if that's useful.
<pre>`
checking outputs of '/nix/store/bb9jl9r08w4fy5wj07d36frhw54rq1vc-discord-0.0.15.drv'...
unpacking sources
unpacking source archive /nix/store/nr94jc8l68k243pf3v1xgkka02m995n2-discord-0.0.15.tar.gz
source root is Discord
setting SOURCE_DATE_EPOCH to timestamp 1621890960 of file Discord/swiftshader/libGLESv2.so
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
gappsWrapperArgsHook
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2614f2y7n0ch0p8gdrvri3mchfm80wpn-discord-0.0.15
shrinking /nix/store/2614f2y7n0ch0p8gdrvri3mchfm80wpn-discord-0.0.15/opt/Discord/chrome-sandbox
shrinking /nix/store/2614f2y7n0ch0p8gdrvri3mchfm80wpn-discord-0.0.15/opt/Discord/libEGL.so
shrinking /nix/store/2614f2y7n0ch0p8gdrvri3mchfm80wpn-discord-0.0.15/opt/Discord/libGLESv2.so
shrinking /nix/store/2614f2y7n0ch0p8gdrvri3mchfm80wpn-discord-0.0.15/opt/Discord/libffmpeg.so
shrinking /nix/store/2614f2y7n0ch0p8gdrvri3mchfm80wpn-discord-0.0.15/opt/Discord/libvk_swiftshader.so
shrinking /nix/store/2614f2y7n0ch0p8gdrvri3mchfm80wpn-discord-0.0.15/opt/Discord/libvulkan.so
shrinking /nix/store/2614f2y7n0ch0p8gdrvri3mchfm80wpn-discord-0.0.15/opt/Discord/swiftshader/libGLESv2.so
shrinking /nix/store/2614f2y7n0ch0p8gdrvri3mchfm80wpn-discord-0.0.15/opt/Discord/swiftshader/libEGL.so
shrinking /nix/store/2614f2y7n0ch0p8gdrvri3mchfm80wpn-discord-0.0.15/opt/Discord/.Discord-wrapped
rewriting symlink /nix/store/2614f2y7n0ch0p8gdrvri3mchfm80wpn-discord-0.0.15/bin/Discord to be relative to /nix/store/2614f2y7n0ch0p8gdrvri3mchfm80wpn-discord-0.0.15
rewriting symlink /nix/store/2614f2y7n0ch0p8gdrvri3mchfm80wpn-discord-0.0.15/share/pixmaps/discord.png to be relative to /nix/store/2614f2y7n0ch0p8gdrvri3mchfm80wpn-discord-0.0.15
strip is /nix/store/77i6h1kjpdww9zzpvkmgyym2mz65yff1-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2614f2y7n0ch0p8gdrvri3mchfm80wpn-discord-0.0.15/bin
patching script interpreter paths in /nix/store/2614f2y7n0ch0p8gdrvri3mchfm80wpn-discord-0.0.15
/nix/store/2614f2y7n0ch0p8gdrvri3mchfm80wpn-discord-0.0.15/opt/Discord/postinst.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a4yw1svqqk4d8lhwinn9xp847zz9gfma-bash-4.4-p23/bin/sh"
checking for references to /build/ in /nix/store/2614f2y7n0ch0p8gdrvri3mchfm80wpn-discord-0.0.15...
automatically fixing dependencies for ELF files
searching for dependencies of /nix/store/2614f2y7n0ch0p8gdrvri3mchfm80wpn-discord-0.0.15/opt/Discord/chrome-sandbox
searching for dependencies of /nix/store/2614f2y7n0ch0p8gdrvri3mchfm80wpn-discord-0.0.15/opt/Discord/libEGL.so
searching for dependencies of /nix/store/2614f2y7n0ch0p8gdrvri3mchfm80wpn-discord-0.0.15/opt/Discord/libGLESv2.so
searching for dependencies of /nix/store/2614f2y7n0ch0p8gdrvri3mchfm80wpn-discord-0.0.15/opt/Discord/libffmpeg.so
searching for dependencies of /nix/store/2614f2y7n0ch0p8gdrvri3mchfm80wpn-discord-0.0.15/opt/Discord/libvk_swiftshader.so
searching for dependencies of /nix/store/2614f2y7n0ch0p8gdrvri3mchfm80wpn-discord-0.0.15/opt/Discord/libvulkan.so
searching for dependencies of /nix/store/2614f2y7n0ch0p8gdrvri3mchfm80wpn-discord-0.0.15/opt/Discord/swiftshader/libGLESv2.so
searching for dependencies of /nix/store/2614f2y7n0ch0p8gdrvri3mchfm80wpn-discord-0.0.15/opt/Discord/swiftshader/libEGL.so
searching for dependencies of /nix/store/2614f2y7n0ch0p8gdrvri3mchfm80wpn-discord-0.0.15/opt/Discord/.Discord-wrapped
/nix/store/2614f2y7n0ch0p8gdrvri3mchfm80wpn-discord-0.0.15
</pre>`

**To Reproduce**
Steps to reproduce the behavior:
1. nix-env -f . -iA discord
2. Discord

**Expected behavior**
Discord starting.

**Additional context**
I built Discord from master since, it now refuses to run any version < 0.0.15, and the update hasn't landed in `nixpkgs-unstable` yet.

**Notify maintainers**

@MP2E

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.107, NixOS, 21.11pre291991.ea7d4aa9b82 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - channels(root): `"nixos-21.11pre291991.ea7d4aa9b82"`
 - channels(ngyj): `"nixpkgs-21.05pre291370.dcd5d9a8e5c"`
 - nixpkgs: `/home/ngyj/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124368
