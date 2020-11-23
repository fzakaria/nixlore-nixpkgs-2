From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam-run: many symbol lookup error, undefined symbol
Date: Mon, 23 Nov 2020 15:56:07 +0000
Message-ID: <104676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104676
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Since yesterday, steam-run is giving me strange errors. For example, when I start steam-run I get an error:
```
$ steam-run bash
/nix/store/mbrhnpc8a5kh5pyp92hnfbnlyywp5qdx-gnupg-2.2.23/bin/gpg-connect-agent: symbol lookup error: /lib64/libc.so.6: undefined symbol: _dl_fatal_printf, version GLIBC_PRIVATE
bash-4.4$
```
Also, I cannot run Natron anymore while before it was working fine:
```
$ QT_X11_NO_MITSHM=1 steam-run ./Natron
/home/leo/Documents/Logiciels/Multimedia/Natron/bin/Natron: symbol lookup error: /lib64/libfontconfig.so.1: undefined symbol: FT_Done_MM_Var
```
and I also experienced strange issues with appimage-run, so not sure if it's related https://github.com/NixOS/nixpkgs/issues/104614.

**To Reproduce**
Steps to reproduce the behavior:
1. On NixOs 20.09, install `steam-run` and type:
```
$ steam-run bash
```
or download Natron's portable on this page, extract, and run:
```
QT_X11_NO_MITSHM=1 steam-run ./Natron
```
I'm not sure if it's relevant, but I've emacs installed from unstable, most of my system installed from 20.09, commit `58f9c4c7d3a`, and a few packages are installed from 20.03 commit `f05c380a51da` (kmymoney, kdenlive, and sageWithDoc).

**Expected behavior**
I don't expect to see errors about undefined symbols.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

warning: unknown setting 'extra-sandbox-paths'
warning: unknown setting 'extra-sandbox-paths'
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.77, NixOS, 21.03pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
warning: unknown setting 'extra-sandbox-paths'
 - version: `nix-env (Nix) 2.4pre20201102_550e11f`
warning: unknown setting 'extra-sandbox-paths'
 - channels(root): `"nixos-20.09.1984.9da0758c1cd, nixos-unstable-21.03pre253060.a322b32e9d7"`
warning: unknown setting 'extra-sandbox-paths'
 - channels(me): `"home-manager, nixos-unstable-21.03pre250162.34ad166a830"`
warning: unknown setting 'extra-sandbox-paths'
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```
-- EDIT --
I just tried to install instead an older steam-run, coming from 20.03, and it work (well, better). I just have an issue after Natron starts, since it gives errors about missing drivers, but I'm thinking that it may be related to [this](https://github.com/NixOS/nixpkgs/issues/94315#issuecomment-673448547) since the driver's version is different from the version required by steam-run. Anyway, this means that the issue with symbols is only in recent version of `steam-run`.
```
$ LIBGL_DEBUG=verbose QT_X11_NO_MITSHM=1 steam-run ./Natron
Fontconfig warning: "/etc/fonts/2.11/fonts.conf", line 5: unknown element "description"
Fontconfig error: "/etc/fonts/2.11/fonts.conf", line 5: invalid attribute 'domain'
Fontconfig warning: "/etc/fonts/conf.d/10-hinting-slight.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/10-scale-bitmap-fonts.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/20-unhint-small-vera.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/30-metric-aliases.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/40-nonlatin.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/45-generic.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/45-latin.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/49-sansserif.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/50-user.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/51-local.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/60-generic.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/60-latin.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/65-nonlatin.conf", line 4: unknown element "description"
Fontconfig error: Cannot load config file from /etc/fonts/2.11/fonts.conf
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/leo/.drirc: No such file or directory.
libGL: using driver i915 for 7
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/leo/.drirc: No such file or directory.
libGL: using driver i915 for 7
libGL: pci id for fd 7: 8086:3ea0, driver iris
libGL: MESA-LOADER: failed to open /run/opengl-driver/lib/dri/iris_dri.so: /lib64/libc.so.6: version `GLIBC_2.32' not found (required by /run/opengl-driver/lib/dri/iris_dri.so)
libGL error: MESA-LOADER: failed to open iris (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: iris
libGL: using driver i915 for 7
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/leo/.drirc: No such file or directory.
libGL: using driver i915 for 7
libGL: pci id for fd 7: 8086:3ea0, driver iris
libGL: MESA-LOADER: failed to open /run/opengl-driver/lib/dri/iris_dri.so: /lib64/libc.so.6: version `GLIBC_2.32' not found (required by /run/opengl-driver/lib/dri/iris_dri.so)
libGL error: MESA-LOADER: failed to open iris (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: iris
libGL: MESA-LOADER: failed to open /run/opengl-driver/lib/dri/swrast_dri.so: /lib64/libc.so.6: version `GLIBC_2.32' not found (required by /run/opengl-driver/lib/dri/swrast_dri.so)
libGL error: MESA-LOADER: failed to open swrast (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: swrast
X Error: GLXBadContext 158
  Extension:    152 (Uknown extension)
  Minor opcode: 6 (Unknown request)
  Resource id:  0x6200044
X Error: BadValue (integer parameter out of range for operation) 2
  Extension:    152 (Uknown extension)
  Minor opcode: 3 (Unknown request)
  Resource id:  0x0
X Error: GLXBadContext 158
  Extension:    152 (Uknown extension)
  Minor opcode: 6 (Unknown request)
  Resource id:  0x620008e
[xcb] Unknown sequence number while processing queue
[xcb] Most likely this is a multi-threaded client and XInitThreads has not been called
[xcb] Aborting, sorry about that.
Natron: xcb_io.c:260: poll_for_event: Assertion `!xcb_xlib_threads_sequence_lost' failed.
/home/me/Natron : ligne 31 :  4860 Aborted                 (core dumped)$DIR/bin/Natron -style fusion $*

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104676
