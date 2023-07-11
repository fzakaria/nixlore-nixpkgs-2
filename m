From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve: > curl: (3) URL rejected: Malformed input to a URL function
Date: Tue, 11 Jul 2023 15:49:18 +0000
Message-ID: <242091.c1631072627@nixpkgs.nixlore.dev>
In-Reply-To: <242091@nixpkgs.nixlore.dev>
References: <242091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242091#issuecomment-1631072627
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I can DL the sources, but uncompressing fills up the build folder and ends in a `No space left on device` error :/
(which is seemingly not catched as the execution seems to follow afterward)
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/rfxva36fcys7lmmqlmdjh1m6006zmgzy-davinci-resolve-src.zip
source root is /build
setting SOURCE_DATE_EPOCH to timestamp 1677805864 of file /build/DaVinci_Resolve_18.1.4_Linux.run
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
no Makefile or custom buildPhase, doing nothing
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Uncompress DaVinci_Resolve_18.1.4_Linux.run of type 02 @ offset 193760

Write on output file failed because No space left on device

FATAL ERROR: writer: failed to write file /build/home/.cache/appimage-run/cab14d6a6a873f649e79e1a8b6a2a446e5762bae012fc7b3d318c9d9bee5500e/Onboarding/lib/libQt5Core.so.5
DaVinci_Resolve_18.1.4_Linux.run is now installed in /build/home/.cache/appimage-run/cab14d6a6a873f649e79e1a8b6a2a446e5762bae012fc7b3d318c9d9bee5500e
/build/home/.cache/appimage-run/cab14d6a6a873f649e79e1a8b6a2a446e5762bae012fc7b3d318c9d9bee5500e/AppRun: line 346: /build/home/.cache/appimage-run/cab14d6a6a873f649e79e1a8b6a2a446e5762bae012fc7b3d318c9d9bee5500e/installer: No such file or directory
Copying '/nix/store/j8r6n62rac9g3avws5nbhrvs3a2s413f-davinci-resolve.desktop/share/applications/davinci-resolve.desktop' into '/nix/store/n3xwz7wspbcs4ixb03ldax1plwv5m9mz-davinci-resolve-18.1.4/share/applications'
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n3xwz7wspbcs4ixb03ldax1plwv5m9mz-davinci-resolve-18.1.4
checking for references to /build/ in /nix/store/n3xwz7wspbcs4ixb03ldax1plwv5m9mz-davinci-resolve-18.1.4...
patching script interpreter paths in /nix/store/n3xwz7wspbcs4ixb03ldax1plwv5m9mz-davinci-resolve-18.1.4
ln: failed to create symbolic link '/nix/store/n3xwz7wspbcs4ixb03ldax1plwv5m9mz-davinci-resolve-18.1.4/libs/libcrypt.so.1': No such file or directory
/nix/store/blpvf60m29q02c0lc5fyhim30ma4y1vv-stdenv-linux/setup: line 144: pop_var_context: head of shell_variables not a function context
```
I tried setting `TMPDIR` to a folder on a partition with lot's of space without success :/ Do you know how to avoid this?

df -h
```
Filesystem      Size  Used Avail Use% Mounted on
devtmpfs        1,6G     0  1,6G   0% /dev
tmpfs            16G  192K   16G   1% /dev/shm
tmpfs           7,8G   16M  7,8G   1% /run
tmpfs            16G  624K   16G   1% /run/wrappers
/dev/nvme0n1p2  503G   34G  445G   7% /
tmpfs           4,0G  248M  3,8G   7% /tmp
/dev/nvme0n1p1 1022M   28M  995M   3% /boot
/dev/nvme0n1p3 1007G   30G  926G   4% /home
tmpfs           3,2G  112K  3,2G   1% /run/user/1000
```
