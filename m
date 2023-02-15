From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TightVNC Broken on Darwin aarch64
Date: Wed, 15 Feb 2023 17:21:39 +0000
Message-ID: <216505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216505
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Fails to build.

### Steps To Reproduce

Tried on both 22.11, and latest unstable
```sh
nix-env -iA nixpkgs.tightvnc -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/c64baa1fb4cb61622ac1d3ad362089db8727d80e.tar.gz


installing 'tightvnc-1.3.10'
this derivation will be built:
  /nix/store/rkwnq482bgns1k65v0hspflhbxkmz2cs-tightvnc-1.3.10.drv
building '/nix/store/rkwnq482bgns1k65v0hspflhbxkmz2cs-tightvnc-1.3.10.drv'...
unpacking sources
unpacking source archive /nix/store/xyiq8fivb44hdldgnn5f9yh4wmid1g5p-tightvnc-1.3.10_unixsrc.tar.bz2
source root is vnc_unixsrc
setting SOURCE_DATE_EPOCH to timestamp 1236245144 of file vnc_unixsrc/WhatsNew
patching sources
applying patch /nix/store/y6fhgbl1mgs925d2rbd77pnkcdg2ia6q-1.3.10-CVE-2019-15678.patch
patching file vncviewer/rfbproto.c
applying patch /nix/store/ydjyvnzxkarldkxwk0a8v5rm4pkdnxsw-1.3.10-CVE-2019-15679.patch
patching file vncviewer/rfbproto.c
applying patch /nix/store/zbk68gb9q55932qdmbgbf6jd4h5xfnqn-1.3.10-CVE-2019-15680.patch
patching file vncviewer/zlib.c
applying patch /nix/store/gxwzbdfk7z5vv08crbhsk6dq9fddlijd-1.3.10-CVE-2019-8287.patch
patching file vncviewer/corre.c
updateAutotoolsGnuConfigScriptsPhase
configuring
configuring with imake: ''
imake -DUseInstalled -I/nix/store/syym3ry3hzvva8fwygjyhrrx47lvxfhm-imake-1.0.8/lib/X11/config
make Makefiles
making Makefiles in libvncauth...
make[1]: Entering directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc'
In file included from Imakefile.c:14:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:1081:16: Warning: value of undefined symbol LinuxBinUtilsMajorVersion is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:382:13: Warning: value of undefined symbol XF86Server is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:783:10: Warning: value of undefined symbol HasCThreads is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:3860:18: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4077:13: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4098:13: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4120:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4138:13: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4159:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4211:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4230:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4302:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4332:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4348:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4419:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
make[1]: Leaving directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc'
make[1]: Entering directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/libvncauth'
make[1]: Nothing to be done for 'Makefiles'.
make[1]: Leaving directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/libvncauth'
making Makefiles in vncviewer...
make[1]: Entering directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc'
In file included from Imakefile.c:14:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:1081:16: Warning: value of undefined symbol LinuxBinUtilsMajorVersion is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:382:13: Warning: value of undefined symbol XF86Server is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:783:10: Warning: value of undefined symbol HasCThreads is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:3860:18: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4077:13: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4098:13: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4120:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4138:13: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4159:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4211:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4230:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4302:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4332:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4348:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4419:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
make[1]: Leaving directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc'
make[1]: Entering directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/vncviewer'
make[1]: Nothing to be done for 'Makefiles'.
make[1]: Leaving directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/vncviewer'
making Makefiles in vncpasswd...
make[1]: Entering directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc'
In file included from Imakefile.c:14:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:1081:16: Warning: value of undefined symbol LinuxBinUtilsMajorVersion is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:382:13: Warning: value of undefined symbol XF86Server is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:783:10: Warning: value of undefined symbol HasCThreads is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:3860:18: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4077:13: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4098:13: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4120:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4138:13: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4159:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4211:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4230:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4302:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4332:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4348:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4419:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
make[1]: Leaving directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc'
make[1]: Entering directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/vncpasswd'
make[1]: Nothing to be done for 'Makefiles'.
make[1]: Leaving directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/vncpasswd'
making Makefiles in vncconnect...
make[1]: Entering directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc'
In file included from Imakefile.c:14:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:1081:16: Warning: value of undefined symbol LinuxBinUtilsMajorVersion is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:382:13: Warning: value of undefined symbol XF86Server is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:783:10: Warning: value of undefined symbol HasCThreads is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:3860:18: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4077:13: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4098:13: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4120:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4138:13: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4159:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4211:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4230:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4302:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4332:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4348:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
In file included from Imakefile.c:14:2:
In file included from /nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/Imake.tmpl:2157:2:
/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/lib/X11/config/X11.tmpl:4419:12: Warning: value of undefined symbol UseInstalledOnCrossCompile is 0
make[1]: Leaving directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc'
make[1]: Entering directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/vncconnect'
make[1]: Nothing to be done for 'Makefiles'.
make[1]: Leaving directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/vncconnect'
make includes
including in ./libvncauth...
make[1]: Entering directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/libvncauth'
make[1]: Nothing to be done for 'includes'.
make[1]: Leaving directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/libvncauth'
including in ./vncviewer...
make[1]: Entering directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/vncviewer'
make[1]: Nothing to be done for 'includes'.
make[1]: Leaving directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/vncviewer'
including in ./vncpasswd...
make[1]: Entering directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/vncpasswd'
make[1]: Nothing to be done for 'includes'.
make[1]: Leaving directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/vncpasswd'
including in ./vncconnect...
make[1]: Entering directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/vncconnect'
make[1]: Nothing to be done for 'includes'.
make[1]: Leaving directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/vncconnect'
make depend
depending in ./libvncauth...
make[1]: Entering directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/libvncauth'
gccmakedep  -- -I. -I../include  -I/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/include    DarwinMachineDefines -D__DARWIN__                                 -DNO_ALLOCA -DCSRG_BASED         -- vncauth.c d3des.c
make[1]: Leaving directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/libvncauth'
depending in ./vncviewer...
make[1]: Entering directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/vncviewer'
gccmakedep  -- -I../include -I. -I/usr/local/include -I/usr/local/include -I/usr/include  -I/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/include    DarwinMachineDefines -D__DARWIN__                                 -DNO_ALLOCA -DCSRG_BASED         -- argsresources.c   caps.c   colour.c   cursor.c   desktop.c   dialogs.c   fullscreen.c   listen.c   misc.c   popup.c   rfbproto.c   selection.c   shm.c   sockets.c   tunnel.c   vncviewer.c
make[1]: Leaving directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/vncviewer'
depending in ./vncpasswd...
make[1]: Entering directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/vncpasswd'
gccmakedep  -- -I../include  -I/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/include    DarwinMachineDefines -D__DARWIN__                                 -DNO_ALLOCA -DCSRG_BASED         -- vncpasswd.c
make[1]: Leaving directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/vncpasswd'
depending in ./vncconnect...
make[1]: Entering directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/vncconnect'
gccmakedep  --   -I/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/include    DarwinMachineDefines -D__DARWIN__                                 -DNO_ALLOCA -DCSRG_BASED         -- 
make[1]: Leaving directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/vncconnect'
building
build flags: SHELL=/nix/store/7d0r8p4qfwl53wnvszcc4mjpnq4l23q3-bash-5.1-p16/bin/bash
making all in ./libvncauth...
make[1]: Entering directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/libvncauth'
cc -O -Wall -Wpointer-arith -no-cpp-precomp   -I. -I../include  -I/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/include    DarwinMachineDefines -D__DARWIN__                                 -DNO_ALLOCA -DCSRG_BASED          -c -o vncauth.o vncauth.c
clang-11: error: no such file or directory: 'DarwinMachineDefines'
make[1]: *** [<builtin>: vncauth.o] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/libvncauth'
making all in ./vncviewer...
make[1]: Entering directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/vncviewer'
cc -O -Wall -Wpointer-arith -no-cpp-precomp   -I../include -I. -I/usr/local/include -I/usr/local/include -I/usr/include  -I/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/include    DarwinMachineDefines -D__DARWIN__                                 -DNO_ALLOCA -DCSRG_BASED          -c -o argsresources.o argsresources.c
clang-11: error: no such file or directory: 'DarwinMachineDefines'
make[1]: *** [<builtin>: argsresources.o] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/vncviewer'
making all in ./vncpasswd...
make[1]: Entering directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/vncpasswd'
cc -O -Wall -Wpointer-arith -no-cpp-precomp   -I../include  -I/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/include    DarwinMachineDefines -D__DARWIN__                                 -DNO_ALLOCA -DCSRG_BASED          -c -o vncpasswd.o vncpasswd.c
clang-11: error: no such file or directory: 'DarwinMachineDefines'
make[1]: *** [<builtin>: vncpasswd.o] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/vncpasswd'
making all in ./vncconnect...
make[1]: Entering directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/vncconnect'
cc -O -Wall -Wpointer-arith -no-cpp-precomp     -I/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/include    DarwinMachineDefines -D__DARWIN__                                 -DNO_ALLOCA -DCSRG_BASED          -c -o vncconnect.o vncconnect.c
clang-11: error: no such file or directory: 'DarwinMachineDefines'
make[1]: *** [<builtin>: vncconnect.o] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/vncconnect'
make: *** [Makefile:877: all] Error 2
error: builder for '/nix/store/rkwnq482bgns1k65v0hspflhbxkmz2cs-tightvnc-1.3.10.drv' failed with exit code 2;
       last 10 log lines:
       > clang-11: error: no such file or directory: 'DarwinMachineDefines'
       > make[1]: *** [<builtin>: vncpasswd.o] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/vncpasswd'
       > making all in ./vncconnect...
       > make[1]: Entering directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/vncconnect'
       > cc -O -Wall -Wpointer-arith -no-cpp-precomp     -I/nix/store/a3knw73p730lz3i86pg5mhkcydjf99a6-xorg-cf-files-1.0.7/include    DarwinMachineDefines -D__DARWIN__                                 -DNO_ALLOCA -DCSRG_BASED          -c -o vncconnect.o vncconnect.c
       > clang-11: error: no such file or directory: 'DarwinMachineDefines'
       > make[1]: *** [<builtin>: vncconnect.o] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-tightvnc-1.3.10.drv-0/vnc_unixsrc/vncconnect'
       > make: *** [Makefile:877: all] Error 2
       For full logs, run 'nix log /nix/store/rkwnq482bgns1k65v0hspflhbxkmz2cs-tightvnc-1.3.10.drv'.

jeffhykin/repos on  master [$!] took 5s 
```
### Expected behavior

Either 1. Say system not supported 2. Work

### Additional context

Does build on intel MacOS, running Mojave. However, `tightvnc` also lists redox, powerpc, and solaris, all of which I am more than a little bit skeptical of it supporting. But this is more of a complaint about `platform` attribute sometimes being `mightPossiblySuportThesePlatforms` and other times being `supportsAtLeastThesePlatformsButMightAlsoSupportOthers`.

### Notify maintainers

No maintainers listed

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216505
