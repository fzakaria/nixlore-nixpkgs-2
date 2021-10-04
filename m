From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pantheon.switchboard-plug-parental-controls: init at 8.0.1
Date: Mon, 04 Oct 2021 02:33:35 +0000
Message-ID: <140430.c933096780@nixpkgs.nixlore.dev>
In-Reply-To: <140430@nixpkgs.nixlore.dev>
References: <140430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140430#issuecomment-933096780
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It currently fails to build.

  full output
```
[davidak@gaming:~/code/nixpkgs]$ nix-build . -A pantheon.switchboard-plug-parental-controls
these derivations will be built:
  /nix/store/dvqi8cdzc21gg7qzjz1ccildgg4fjky2-switchboard-plug-parental-controls-6.0.0.drv
building '/nix/store/dvqi8cdzc21gg7qzjz1ccildgg4fjky2-switchboard-plug-parental-controls-6.0.0.drv'...
unpacking sources
unpacking source archive /nix/store/xwfd49jzdr7z3490zs6algqhln7cdxpa-source
source root is source
patching sources
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/xz0lxir7iglzcw36zmcw3i6ldysbaz1x-switchboard-plug-parental-controls-6.0.0/lib --libexecdir=/nix/store/xz0lxir7iglzcw36zmcw3i6ldysbaz1x-switchboard-plug-parental-controls-6.0.0/libexec         --bindir=/nix/store/xz0lxir7iglzcw36zmcw3i6ldysbaz1x-switchboard-plug-parental-controls-6.0.0/bin --sbindir=/nix/store/xz0lxir7iglzcw36zmcw3i6ldysbaz1x-switchboard-plug-parental-controls-6.0.0/sbin         --includedir=/nix/store/xz0lxir7iglzcw36zmcw3i6ldysbaz1x-switchboard-plug-parental-controls-6.0.0/include         --mandir=/nix/store/xz0lxir7iglzcw36zmcw3i6ldysbaz1x-switchboard-plug-parental-controls-6.0.0/share/man --infodir=/nix/store/xz0lxir7iglzcw36zmcw3i6ldysbaz1x-switchboard-plug-parental-controls-6.0.0/share/info         --localedir=/nix/store/xz0lxir7iglzcw36zmcw3i6ldysbaz1x-switchboard-plug-parental-controls-6.0.0/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/xz0lxir7iglzcw36zmcw3i6ldysbaz1x-switchboard-plug-parental-controls-6.0.0
The Meson build system
Version: 0.57.1
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: parental-controls
Project version: 6.0.0
C compiler for the host machine: gcc (gcc 10.3.0 "gcc (GCC) 10.3.0")
C linker for the host machine: gcc ld.bfd 2.35.1
Vala compiler for the host machine: valac (valac 0.52.5)
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: /nix/store/abzvpq14cipsiv3nn7rx800na8ig1j3f-pkg-config-wrapper-0.29.2/bin/pkg-config (0.29.2)
Run-time dependency polkit-gobject-1 found: YES 0.119
Run-time dependency glib-2.0 found: YES 2.68.4
Run-time dependency gio-2.0 found: YES 2.68.4
Run-time dependency gio-unix-2.0 found: YES 2.68.4
Run-time dependency gobject-2.0 found: YES 2.68.4
Run-time dependency granite found: YES 6.1.1
Run-time dependency gtk+-3.0 found: YES 3.24.30
Run-time dependency gee-0.8 found: YES 0.20.4
Run-time dependency flatpak found: YES 1.10.2
Run-time dependency malcontent-0 found: YES 0.10.1
Run-time dependency libhandy-1 found: YES 1.4.0
Run-time dependency accountsservice found: YES 0.6.55
Run-time dependency systemd found: YES 249
Library posix found: YES
Run-time dependency dbus-1 found: YES 1.12.20
Configuring pantheon-parental-controls.service using configuration
Configuring screentime-limits.policy.in using configuration
Configuring org.pantheon.ParentalControls.service using configuration
Configuring pantheon-parental-controls-client.desktop using configuration
Configuring Constants.vala using configuration
Run-time dependency switchboard-2.0 found: YES 6.0.0
Build targets in project: 11

Found ninja-1.10.2 at /nix/store/dvdph40kdis6mgdi47w57pkmr00k5n5w-ninja-1.10.2/bin/ninja
meson: enabled parallel building
building
build flags: -j16 -l16
[17/44] Compiling Vala source ../src/plug/MainView.vala ../src/plug/Plug.vala ../src/plug/Views/AppsView.vala ../src/plug/Views/TimeLimitView.vala ../src/plug/Views/InternetView.vala ../src/plug/Widgets/UserList.vala ../src/plug/Widgets/UserItem.vala ../src/plug/Widgets/ControlPage.vala ../src/plug/Widgets/AppChooser.vala ../src/plug/Widgets/AppRow.vala ../src/common/Utils.vala src/common/Constants.vala ../src/common/PAM/Writer.vala ../src/common/PAM/Token.vala ../src/common/PAM/Reader.valaonstants.vala ../src/common/PAM/Writer.vala ../src/common/PAM/Token.vala ../src/common/PAM/Reader.vala
../src/plug/Widgets/UserItem.vala:98.13-98.38: warning: `Hdy.Avatar.set_image_load_func' has been deprecated since 1.2
Compilation succeeded - 1 warning(s)
[44/44] Linking target src/plug/libparental-controls.soo.p/meson-generated_Utils.c.oUtils.c.oKKDialog.c.on.c.o
glibPreInstallPhase
installing
install flags: install
[0/1] Installing files.
Installing data/io.elementary.switchboard.screentime-limits.policy to /nix/store/xz0lxir7iglzcw36zmcw3i6ldysbaz1x-switchboard-plug-parental-controls-6.0.0/share/polkit-1/actions/
Installing data/io.elementary.switchboard.parental-controls.appdata.xml to /nix/store/xz0lxir7iglzcw36zmcw3i6ldysbaz1x-switchboard-plug-parental-controls-6.0.0/share/metainfo
Installing src/client/pantheon-parental-controls-client to /nix/store/xz0lxir7iglzcw36zmcw3i6ldysbaz1x-switchboard-plug-parental-controls-6.0.0/libexec
Installing src/daemon/pantheon-parental-controls-daemon to /nix/store/xz0lxir7iglzcw36zmcw3i6ldysbaz1x-switchboard-plug-parental-controls-6.0.0/bin
Installing src/plug/libparental-controls.so to /nix/store/xz0lxir7iglzcw36zmcw3i6ldysbaz1x-switchboard-plug-parental-controls-6.0.0/lib/switchboard/system
Installation failed due to insufficient permissions.
Attempting to use polkit to gain elevated privileges...
pkexec must be setuid root
FAILED: meson-install
/nix/store/452pbrsanrjbz6zj5l7b5b6ywzhi5bw4-meson-0.57.1/bin/meson install --no-rebuild
ninja: build stopped: subcommand failed.
builder for '/nix/store/dvqi8cdzc21gg7qzjz1ccildgg4fjky2-switchboard-plug-parental-controls-6.0.0.drv' failed with exit code 1
error: build of '/nix/store/dvqi8cdzc21gg7qzjz1ccildgg4fjky2-switchboard-plug-parental-controls-6.0.0.drv' failed
```
**Update**: Fixed it by adding

`PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR = "${placeholder "out"}/lib/systemd/system";`

I tried adding this before, which seems to have the same purpose, but it did not fix it:
```
  configureFlags = [
    "--with-systemdsystemunitdir=${placeholder "out"}/etc/systemd/system"
  ];
```
