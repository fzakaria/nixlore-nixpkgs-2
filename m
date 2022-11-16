From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fwupd: 1.8.4 -> 1.8.7
Date: Wed, 16 Nov 2022 03:50:14 +0000
Message-ID: <201441.patch.054380645ea8@nixpkgs.nixlore.dev>
In-Reply-To: <201441@nixpkgs.nixlore.dev>
References: <201441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201441/commits/054380645ea8340604ef5c1179d5cb3b14cd5486
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...d-option-for-installation-sysconfdir.patch | 216 ++++++++++++++++++
 ...002-nixos-install-fwupdplugin-to-out.patch |  73 ++++++
 ...ixos-introduce-installed_test_prefix.patch |  60 +++++
 ...004-nixos-get-efi-app-from-fwupd-efi.patch |  25 ++
 ...d-option-for-installation-sysconfdir.patch | 194 ----------------
 .../linux/firmware/fwupd/default.nix          |  48 ++--
 .../linux/firmware/fwupd/efi-app-path.patch   |  13 --
 .../fwupd/install-fwupdplugin-to-out.patch    |  37 ---
 .../firmware/fwupd/installed-tests-path.patch |  59 -----
 9 files changed, 400 insertions(+), 325 deletions(-)
 create mode 100644 pkgs/os-specific/linux/firmware/fwupd/0001-nixos-add-option-for-installation-sysconfdir.patch
 create mode 100644 pkgs/os-specific/linux/firmware/fwupd/0002-nixos-install-fwupdplugin-to-out.patch
 create mode 100644 pkgs/os-specific/linux/firmware/fwupd/0003-nixos-introduce-installed_test_prefix.patch
 create mode 100644 pkgs/os-specific/linux/firmware/fwupd/0004-nixos-get-efi-app-from-fwupd-efi.patch
 delete mode 100644 pkgs/os-specific/linux/firmware/fwupd/add-option-for-installation-sysconfdir.patch
 delete mode 100644 pkgs/os-specific/linux/firmware/fwupd/efi-app-path.patch
 delete mode 100644 pkgs/os-specific/linux/firmware/fwupd/install-fwupdplugin-to-out.patch
 delete mode 100644 pkgs/os-specific/linux/firmware/fwupd/installed-tests-path.patch

diff --git a/pkgs/os-specific/linux/firmware/fwupd/0001-nixos-add-option-for-installation-sysconfdir.patch b/pkgs/os-specific/linux/firmware/fwupd/0001-nixos-add-option-for-installation-sysconfdir.patch
new file mode 100644
index 000000000000..c7bd63082589
--- /dev/null
+++ b/pkgs/os-specific/linux/firmware/fwupd/0001-nixos-add-option-for-installation-sysconfdir.patch
@@ -0,0 +1,216 @@
+From 174009a71362e800e35d512bb33b0aeef91e3c6f Mon Sep 17 00:00:00 2001
+From: Bernardo Meurer <bernardo@meurer.org>
+Date: Tue, 15 Nov 2022 21:59:14 -0500
+Subject: [PATCH 1/4] nixos: add option for installation sysconfdir
+
+---
+ data/bios-settings.d/meson.build | 2 +-
+ data/meson.build                 | 2 +-
+ data/pki/meson.build             | 8 ++++----
+ data/remotes.d/meson.build       | 8 ++++----
+ meson.build                      | 6 ++++++
+ meson_options.txt                | 1 +
+ plugins/dell-esrt/meson.build    | 2 +-
+ plugins/msr/meson.build          | 2 +-
+ plugins/redfish/meson.build      | 2 +-
+ plugins/thunderbolt/meson.build  | 2 +-
+ plugins/uefi-capsule/meson.build | 4 ++--
+ 11 files changed, 23 insertions(+), 16 deletions(-)
+
+diff --git a/data/bios-settings.d/meson.build b/data/bios-settings.d/meson.build
+index b0ff5b106..13ac380d0 100644
+--- a/data/bios-settings.d/meson.build
++++ b/data/bios-settings.d/meson.build
+@@ -1,5 +1,5 @@
+ if build_standalone and host_machine.system() == 'linux'
+ install_data('README.md',
+-  install_dir: join_paths(sysconfdir, 'fwupd', 'bios-settings.d')
++  install_dir: join_paths(sysconfdir_install, 'fwupd', 'bios-settings.d')
+ )
+ endif
+diff --git a/data/meson.build b/data/meson.build
+index 865b20e26..ff1c2657b 100644
+--- a/data/meson.build
++++ b/data/meson.build
+@@ -26,7 +26,7 @@ endif
+ 
+ if build_standalone
+   install_data(['daemon.conf'],
+-    install_dir: join_paths(sysconfdir, 'fwupd')
++    install_dir: join_paths(sysconfdir_install, 'fwupd')
+   )
+   plugin_quirks += files([
+     'power.quirk',
+diff --git a/data/pki/meson.build b/data/pki/meson.build
+index 3649fecea..c3462744b 100644
+--- a/data/pki/meson.build
++++ b/data/pki/meson.build
+@@ -12,13 +12,13 @@ install_data([
+     'GPG-KEY-Linux-Foundation-Firmware',
+     'GPG-KEY-Linux-Vendor-Firmware-Service',
+   ],
+-  install_dir: join_paths(sysconfdir, 'pki', 'fwupd')
++  install_dir: join_paths(sysconfdir_install, 'pki', 'fwupd')
+ )
+ install_data([
+     'GPG-KEY-Linux-Foundation-Metadata',
+     'GPG-KEY-Linux-Vendor-Firmware-Service',
+   ],
+-  install_dir: join_paths(sysconfdir, 'pki', 'fwupd-metadata')
++  install_dir: join_paths(sysconfdir_install, 'pki', 'fwupd-metadata')
+ )
+ endif
+ 
+@@ -26,11 +26,11 @@ if supported_pkcs7
+ install_data([
+     'LVFS-CA.pem',
+   ],
+-  install_dir: join_paths(sysconfdir, 'pki', 'fwupd')
++  install_dir: join_paths(sysconfdir_install, 'pki', 'fwupd')
+ )
+ install_data([
+     'LVFS-CA.pem',
+   ],
+-  install_dir: join_paths(sysconfdir, 'pki', 'fwupd-metadata')
++  install_dir: join_paths(sysconfdir_install, 'pki', 'fwupd-metadata')
+ )
+ endif
+diff --git a/data/remotes.d/meson.build b/data/remotes.d/meson.build
+index 4ef0266f0..ecd3c9610 100644
+--- a/data/remotes.d/meson.build
++++ b/data/remotes.d/meson.build
+@@ -2,7 +2,7 @@ if build_standalone and get_option('lvfs') != 'false'
+   install_data([
+       'lvfs-testing.conf',
+     ],
+-    install_dir: join_paths(sysconfdir, 'fwupd', 'remotes.d')
++    install_dir: join_paths(sysconfdir_install, 'fwupd', 'remotes.d')
+   )
+   con3 = configuration_data()
+   if get_option('lvfs') == 'disabled'
+@@ -20,7 +20,7 @@ if build_standalone and get_option('lvfs') != 'false'
+     output: 'lvfs.conf',
+     configuration: con3,
+     install: true,
+-    install_dir: join_paths(sysconfdir, 'fwupd', 'remotes.d'),
++    install_dir: join_paths(sysconfdir_install, 'fwupd', 'remotes.d'),
+   )
+   i18n.merge_file(
+     input: 'lvfs.metainfo.xml',
+@@ -54,12 +54,12 @@ configure_file(
+   output: 'vendor.conf',
+   configuration: con2,
+   install: true,
+-  install_dir: join_paths(sysconfdir, 'fwupd', 'remotes.d'),
++  install_dir: join_paths(sysconfdir_install, 'fwupd', 'remotes.d'),
+ )
+ configure_file(
+   input: 'vendor-directory.conf',
+   output: 'vendor-directory.conf',
+   configuration: con2,
+   install: true,
+-  install_dir: join_paths(sysconfdir, 'fwupd', 'remotes.d'),
++  install_dir: join_paths(sysconfdir_install, 'fwupd', 'remotes.d'),
+ )
+diff --git a/meson.build b/meson.build
+index d3e08af43..30011f548 100644
+--- a/meson.build
++++ b/meson.build
+@@ -193,6 +193,12 @@ endif
+ mandir = join_paths(prefix, get_option('mandir'))
+ localedir = join_paths(prefix, get_option('localedir'))
+ 
++if get_option('sysconfdir_install') != ''
++  sysconfdir_install = join_paths(prefix, get_option('sysconfdir_install'))
++else
++  sysconfdir_install = sysconfdir
++endif
++
+ diffcmd = find_program('diff')
+ gio = dependency('gio-2.0', version: '>= 2.45.8')
+ giounix = dependency('gio-unix-2.0', version: '>= 2.45.8', required: false)
+diff --git a/meson_options.txt b/meson_options.txt
+index 204690640..6fc7e8437 100644
+--- a/meson_options.txt
++++ b/meson_options.txt
+@@ -1,3 +1,4 @@
++option('sysconfdir_install', type: 'string', value: '', description: 'sysconfdir to use during installation')
+ option('build', type : 'combo', choices : ['all', 'standalone', 'library'], value : 'all', description : 'build type')
+ option('consolekit', type : 'feature', description : 'ConsoleKit support', deprecated: {'true': 'enabled', 'false': 'disabled'})
+ option('static_analysis', type : 'boolean', value : false, description : 'enable GCC static analysis support')
+diff --git a/plugins/dell-esrt/meson.build b/plugins/dell-esrt/meson.build
+index 88c039f85..62a7691f3 100644
+--- a/plugins/dell-esrt/meson.build
++++ b/plugins/dell-esrt/meson.build
+@@ -27,6 +27,6 @@ configure_file(
+   output: 'dell-esrt.conf',
+   configuration: con2,
+   install: true,
+-  install_dir: join_paths(sysconfdir, 'fwupd', 'remotes.d'),
++  install_dir: join_paths(sysconfdir_install, 'fwupd', 'remotes.d'),
+ )
+ endif
+diff --git a/plugins/msr/meson.build b/plugins/msr/meson.build
+index 23ec5ec82..b03826fc0 100644
+--- a/plugins/msr/meson.build
++++ b/plugins/msr/meson.build
+@@ -10,7 +10,7 @@ install_data(['fwupd-msr.conf'],
+ endif
+ 
+ install_data(['msr.conf'],
+-  install_dir: join_paths(sysconfdir, 'fwupd')
++  install_dir: join_paths(sysconfdir_install, 'fwupd')
+ )
+ plugin_builtins += static_library('fu_plugin_msr',
+   sources: [
+diff --git a/plugins/redfish/meson.build b/plugins/redfish/meson.build
+index 1e35b6ce9..33ca1447f 100644
+--- a/plugins/redfish/meson.build
++++ b/plugins/redfish/meson.build
+@@ -35,7 +35,7 @@ plugin_builtin_redfish = static_library('fu_plugin_redfish',
+ plugin_builtins += plugin_builtin_redfish
+ 
+ install_data(['redfish.conf'],
+-  install_dir: join_paths(sysconfdir, 'fwupd'),
++  install_dir: join_paths(sysconfdir_install, 'fwupd'),
+   install_mode: 'rw-r-----',
+ )
+ 
+diff --git a/plugins/thunderbolt/meson.build b/plugins/thunderbolt/meson.build
+index 71d930e62..399fb5781 100644
+--- a/plugins/thunderbolt/meson.build
++++ b/plugins/thunderbolt/meson.build
+@@ -19,7 +19,7 @@ plugin_builtin_thunderbolt = static_library('fu_plugin_thunderbolt',
+ plugin_builtins += plugin_builtin_thunderbolt
+ 
+ install_data(['thunderbolt.conf'],
+-  install_dir: join_paths(sysconfdir, 'fwupd')
++  install_dir: join_paths(sysconfdir_install, 'fwupd')
+ )
+ # we use functions from 2.52 in the tests
+ if get_option('tests') and run_sanitize_unsafe_tests and umockdev.found() and gio.version().version_compare('>= 2.52')
+diff --git a/plugins/uefi-capsule/meson.build b/plugins/uefi-capsule/meson.build
+index b4b038313..9c5407c3f 100644
+--- a/plugins/uefi-capsule/meson.build
++++ b/plugins/uefi-capsule/meson.build
+@@ -20,7 +20,7 @@ if host_machine.system() == 'linux'
+     output: '35_fwupd',
+     configuration: con2,
+     install: true,
+-    install_dir: join_paths(sysconfdir, 'grub.d')
++    install_dir: join_paths(sysconfdir_install, 'grub.d')
+   )
+ elif host_machine.system() == 'freebsd'
+   backend_srcs += 'fu-uefi-backend-freebsd.c'
+@@ -87,7 +87,7 @@ if get_option('compat_cli') and get_option('man')
+ endif
+ 
+ install_data(['uefi_capsule.conf'],
+-  install_dir: join_paths(sysconfdir, 'fwupd')
++  install_dir: join_paths(sysconfdir_install, 'fwupd')
+ )
+ 
+ # add all the .po files as inputs to watch
+-- 
+2.38.1
+
diff --git a/pkgs/os-specific/linux/firmware/fwupd/0002-nixos-install-fwupdplugin-to-out.patch b/pkgs/os-specific/linux/firmware/fwupd/0002-nixos-install-fwupdplugin-to-out.patch
new file mode 100644
index 000000000000..d3e008767c13
--- /dev/null
+++ b/pkgs/os-specific/linux/firmware/fwupd/0002-nixos-install-fwupdplugin-to-out.patch
@@ -0,0 +1,73 @@
+From 5fabcf8be6cc75bf3aa909a33ba86cdfd85ce122 Mon Sep 17 00:00:00 2001
+From: Bernardo Meurer <bernardo@meurer.org>
+Date: Tue, 15 Nov 2022 22:00:32 -0500
+Subject: [PATCH 2/4] nixos: install fwupdplugin to out
+
+This avoids a cycle
+---
+ libfwupdplugin/meson.build        | 5 +++--
+ plugins/modem-manager/meson.build | 2 +-
+ src/meson.build                   | 4 ++--
+ 3 files changed, 6 insertions(+), 5 deletions(-)
+
+diff --git a/libfwupdplugin/meson.build b/libfwupdplugin/meson.build
+index 71667b6bc..b944d97f2 100644
+--- a/libfwupdplugin/meson.build
++++ b/libfwupdplugin/meson.build
+@@ -250,7 +250,7 @@ fwupdplugin = library(
+   ],
+   link_args: cc.get_supported_link_arguments([vflag]),
+   link_depends: fwupdplugin_mapfile,
+-  install_dir: libdir_pkg,
++  install_dir: bindir / '..' / 'lib',
+   install: true
+ )
+ 
+@@ -300,7 +300,8 @@ if introspection.allowed()
+       girtargets,
+       fwupd_gir[0],
+     ],
+-    install: false
++    install: true,
++    install_dir_typelib: bindir / '..' / 'lib' / 'girepository-1.0',
+   )
+ 
+   # Verify the map file is correct -- note we can't actually use the generated
+diff --git a/plugins/modem-manager/meson.build b/plugins/modem-manager/meson.build
+index 325c55e05..290dbdb72 100644
+--- a/plugins/modem-manager/meson.build
++++ b/plugins/modem-manager/meson.build
+@@ -26,7 +26,7 @@ shared_module('fu_plugin_modem_manager',
+   include_directories: plugin_incdirs,
+   install: true,
+   install_rpath: libdir_pkg,
+-  install_dir: libdir_pkg,
++  install_dir: bindir / '..' / 'lib',
+   c_args: cargs,
+   link_with: plugin_libs,
+   dependencies: [
+diff --git a/src/meson.build b/src/meson.build
+index ebb262224..19e333972 100644
+--- a/src/meson.build
++++ b/src/meson.build
+@@ -87,7 +87,7 @@ fwupdutil = library(
+   ],
+   install: true,
+   install_rpath: libdir_pkg,
+-  install_dir: libdir_pkg,
++  install_dir: bindir / '..' / 'lib',
+   include_directories: [
+     root_incdir,
+     fwupd_incdir,
+@@ -199,7 +199,7 @@ fwupdengine = library(
+   sources: fwupd_engine_src,
+   install: true,
+   install_rpath: libdir_pkg,
+-  install_dir: libdir_pkg,
++  install_dir: bindir / '..' / 'lib',
+   include_directories: plugin_incdirs,
+   dependencies: [
+     daemon_dep,
+-- 
+2.38.1
+
diff --git a/pkgs/os-specific/linux/firmware/fwupd/0003-nixos-introduce-installed_test_prefix.patch b/pkgs/os-specific/linux/firmware/fwupd/0003-nixos-introduce-installed_test_prefix.patch
new file mode 100644
index 000000000000..abb3bdfb67cd
--- /dev/null
+++ b/pkgs/os-specific/linux/firmware/fwupd/0003-nixos-introduce-installed_test_prefix.patch
@@ -0,0 +1,60 @@
+From cf3828fd656127dedafa10a3f8513f494964fcc3 Mon Sep 17 00:00:00 2001
+From: Bernardo Meurer <bernardo@meurer.org>
+Date: Tue, 15 Nov 2022 22:03:15 -0500
+Subject: [PATCH 3/4] nixos: introduce installed_test_prefix
+
+---
+ data/installed-tests/meson.build | 2 +-
+ meson.build                      | 5 +++--
+ meson_options.txt                | 1 +
+ 3 files changed, 5 insertions(+), 3 deletions(-)
+
+diff --git a/data/installed-tests/meson.build b/data/installed-tests/meson.build
+index be3d5c6d9..14d45dcaf 100644
+--- a/data/installed-tests/meson.build
++++ b/data/installed-tests/meson.build
+@@ -83,5 +83,5 @@ configure_file(
+   output: 'fwupd-tests.conf',
+   configuration: con2,
+   install: true,
+-  install_dir: join_paths(sysconfdir, 'fwupd', 'remotes.d'),
++  install_dir: join_paths(get_option('installed_test_prefix'), 'etc', 'fwupd', 'remotes.d'),
+ )
+diff --git a/meson.build b/meson.build
+index 30011f548..7ac8c937a 100644
+--- a/meson.build
++++ b/meson.build
+@@ -186,8 +186,8 @@ else
+   datadir = join_paths(prefix, get_option('datadir'))
+   sysconfdir = join_paths(prefix, get_option('sysconfdir'))
+   localstatedir = join_paths(prefix, get_option('localstatedir'))
+-  installed_test_bindir = join_paths(libexecdir, 'installed-tests', meson.project_name())
+-  installed_test_datadir = join_paths(datadir, 'installed-tests', meson.project_name())
++  installed_test_bindir = join_paths(get_option('installed_test_prefix'), 'libexec', 'installed-tests', meson.project_name())
++  installed_test_datadir = join_paths(get_option('installed_test_prefix'), 'share', 'installed-tests', meson.project_name())
+   daemon_dir = join_paths(libexecdir, 'fwupd')
+ endif
+ mandir = join_paths(prefix, get_option('mandir'))
+@@ -498,6 +498,7 @@ gnome = import('gnome')
+ i18n = import('i18n')
+ 
+ conf.set_quoted('FWUPD_PREFIX', prefix)
++conf.set_quoted('FWUPD_INSTALLED_TEST_PREFIX', get_option('installed_test_prefix'))
+ conf.set_quoted('FWUPD_BINDIR', bindir)
+ conf.set_quoted('FWUPD_LIBDIR', libdir)
+ conf.set_quoted('FWUPD_LIBEXECDIR', libexecdir)
+diff --git a/meson_options.txt b/meson_options.txt
+index 6fc7e8437..29832fd08 100644
+--- a/meson_options.txt
++++ b/meson_options.txt
+@@ -57,6 +57,7 @@ option('systemd', type : 'feature', description : 'systemd support', deprecated:
+ option('systemd_unit_user', type : 'string', description : 'User account to use for fwupd-refresh.service (empty for DynamicUser)')
+ option('systemd_root_prefix', type: 'string', value: '', description: 'Directory to base systemd’s installation directories on')
+ option('elogind', type : 'feature', description : 'elogind support', deprecated: {'true': 'enabled', 'false': 'disabled'})
++option('installed_test_prefix', type: 'string', description: 'Prefix for installed tests')
+ option('tests', type : 'boolean', value : true, description : 'enable tests')
+ option('soup_session_compat', type : 'boolean', value : true, description : 'enable SoupSession runtime compatibility support')
+ option('curl', type : 'feature', description : 'libcurl support', deprecated: {'true': 'enabled', 'false': 'disabled'})
+-- 
+2.38.1
+
diff --git a/pkgs/os-specific/linux/firmware/fwupd/0004-nixos-get-efi-app-from-fwupd-efi.patch b/pkgs/os-specific/linux/firmware/fwupd/0004-nixos-get-efi-app-from-fwupd-efi.patch
new file mode 100644
index 000000000000..e0ba074fcaa6
--- /dev/null
+++ b/pkgs/os-specific/linux/firmware/fwupd/0004-nixos-get-efi-app-from-fwupd-efi.patch
@@ -0,0 +1,25 @@
+From 195df43951e0667409d4226a4291fcb32882ee60 Mon Sep 17 00:00:00 2001
+From: Bernardo Meurer <bernardo@meurer.org>
+Date: Tue, 15 Nov 2022 22:07:22 -0500
+Subject: [PATCH 4/4] nixos: get efi app from fwupd-efi
+
+---
+ meson.build | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/meson.build b/meson.build
+index 7ac8c937a..5a23d0c80 100644
+--- a/meson.build
++++ b/meson.build
+@@ -419,7 +419,7 @@ if build_standalone and efiboot.found() and efivar.found()
+     conf.set('HAVE_EFI_TIME_T', '1')
+   endif
+ 
+-  efi_app_location = join_paths(libexecdir, 'fwupd', 'efi')
++  efi_app_location = join_paths(dependency('fwupd-efi').get_variable(pkgconfig: 'prefix'), 'libexec', 'fwupd', 'efi')
+   conf.set_quoted('EFI_APP_LOCATION', efi_app_location)
+ 
+   if host_cpu == 'x86'
+-- 
+2.38.1
+
diff --git a/pkgs/os-specific/linux/firmware/fwupd/add-option-for-installation-sysconfdir.patch b/pkgs/os-specific/linux/firmware/fwupd/add-option-for-installation-sysconfdir.patch
deleted file mode 100644
index 2a6ae96cef11..000000000000
--- a/pkgs/os-specific/linux/firmware/fwupd/add-option-for-installation-sysconfdir.patch
+++ /dev/null
@@ -1,194 +0,0 @@
-diff --git a/data/bios-settings.d/meson.build b/data/bios-settings.d/meson.build
-index b0ff5b106..13ac380d0 100644
---- a/data/bios-settings.d/meson.build
-+++ b/data/bios-settings.d/meson.build
-@@ -1,5 +1,5 @@
- if build_standalone and host_machine.system() == 'linux'
- install_data('README.md',
--  install_dir: join_paths(sysconfdir, 'fwupd', 'bios-settings.d')
-+  install_dir: join_paths(sysconfdir_install, 'fwupd', 'bios-settings.d')
- )
- endif
-diff --git a/data/meson.build b/data/meson.build
-index 3a77a7bfc..747bd1988 100644
---- a/data/meson.build
-+++ b/data/meson.build
-@@ -26,7 +26,7 @@ endif
- 
- if build_standalone
-   install_data(['daemon.conf'],
--    install_dir: join_paths(sysconfdir, 'fwupd')
-+    install_dir: join_paths(sysconfdir_install, 'fwupd')
-   )
-   plugin_quirks += join_paths(meson.current_source_dir(), 'power.quirk')
-   plugin_quirks += join_paths(meson.current_source_dir(), 'cfi.quirk')
-diff --git a/data/pki/meson.build b/data/pki/meson.build
-index 3649fecea..c3462744b 100644
---- a/data/pki/meson.build
-+++ b/data/pki/meson.build
-@@ -12,13 +12,13 @@ install_data([
-     'GPG-KEY-Linux-Foundation-Firmware',
-     'GPG-KEY-Linux-Vendor-Firmware-Service',
-   ],
--  install_dir: join_paths(sysconfdir, 'pki', 'fwupd')
-+  install_dir: join_paths(sysconfdir_install, 'pki', 'fwupd')
- )
- install_data([
-     'GPG-KEY-Linux-Foundation-Metadata',
-     'GPG-KEY-Linux-Vendor-Firmware-Service',
-   ],
--  install_dir: join_paths(sysconfdir, 'pki', 'fwupd-metadata')
-+  install_dir: join_paths(sysconfdir_install, 'pki', 'fwupd-metadata')
- )
- endif
- 
-@@ -26,11 +26,11 @@ if supported_pkcs7
- install_data([
-     'LVFS-CA.pem',
-   ],
--  install_dir: join_paths(sysconfdir, 'pki', 'fwupd')
-+  install_dir: join_paths(sysconfdir_install, 'pki', 'fwupd')
- )
- install_data([
-     'LVFS-CA.pem',
-   ],
--  install_dir: join_paths(sysconfdir, 'pki', 'fwupd-metadata')
-+  install_dir: join_paths(sysconfdir_install, 'pki', 'fwupd-metadata')
- )
- endif
-diff --git a/data/remotes.d/meson.build b/data/remotes.d/meson.build
-index 1d1698a7e..5469d00a6 100644
---- a/data/remotes.d/meson.build
-+++ b/data/remotes.d/meson.build
-@@ -2,7 +2,7 @@ if build_standalone and get_option('lvfs') != 'false'
-   install_data([
-       'lvfs-testing.conf',
-     ],
--    install_dir: join_paths(sysconfdir, 'fwupd', 'remotes.d')
-+    install_dir: join_paths(sysconfdir_install, 'fwupd', 'remotes.d')
-   )
-   con3 = configuration_data()
-   if get_option('lvfs') == 'disabled'
-@@ -15,7 +15,7 @@ if build_standalone and get_option('lvfs') != 'false'
-     output: 'lvfs.conf',
-     configuration: con3,
-     install: true,
--    install_dir: join_paths(sysconfdir, 'fwupd', 'remotes.d'),
-+    install_dir: join_paths(sysconfdir_install, 'fwupd', 'remotes.d'),
-   )
-   i18n.merge_file(
-     input: 'lvfs.metainfo.xml',
-@@ -49,12 +49,12 @@ configure_file(
-   output: 'vendor.conf',
-   configuration: con2,
-   install: true,
--  install_dir: join_paths(sysconfdir, 'fwupd', 'remotes.d'),
-+  install_dir: join_paths(sysconfdir_install, 'fwupd', 'remotes.d'),
- )
- configure_file(
-   input: 'vendor-directory.conf',
-   output: 'vendor-directory.conf',
-   configuration: con2,
-   install: true,
--  install_dir: join_paths(sysconfdir, 'fwupd', 'remotes.d'),
-+  install_dir: join_paths(sysconfdir_install, 'fwupd', 'remotes.d'),
- )
-diff --git a/meson.build b/meson.build
-index e7980e965..2c66e2dc4 100644
---- a/meson.build
-+++ b/meson.build
-@@ -195,6 +195,12 @@ endif
- mandir = join_paths(prefix, get_option('mandir'))
- localedir = join_paths(prefix, get_option('localedir'))
- 
-+if get_option('sysconfdir_install') != ''
-+  sysconfdir_install = join_paths(prefix, get_option('sysconfdir_install'))
-+else
-+  sysconfdir_install = sysconfdir
-+endif
-+
- diffcmd = find_program('diff')
- gio = dependency('gio-2.0', version: '>= 2.45.8')
- giounix = dependency('gio-unix-2.0', version: '>= 2.45.8', required: false)
-diff --git a/meson_options.txt b/meson_options.txt
-index 6cf92e72e..2e8568292 100644
---- a/meson_options.txt
-+++ b/meson_options.txt
-@@ -1,3 +1,4 @@
-+option('sysconfdir_install', type: 'string', value: '', description: 'sysconfdir to use during installation')
- option('build', type : 'combo', choices : ['all', 'standalone', 'library'], value : 'all', description : 'build type')
- option('consolekit', type : 'feature', description : 'ConsoleKit support', deprecated: {'true': 'enabled', 'false': 'disabled'})
- option('static_analysis', type : 'boolean', value : false, description : 'enable GCC static analysis support')
-diff --git a/plugins/dell-esrt/meson.build b/plugins/dell-esrt/meson.build
-index 67bd3b9d9..ad04a91b6 100644
---- a/plugins/dell-esrt/meson.build
-+++ b/plugins/dell-esrt/meson.build
-@@ -38,6 +38,6 @@ configure_file(
-   output: 'dell-esrt.conf',
-   configuration: con2,
-   install: true,
--  install_dir: join_paths(sysconfdir, 'fwupd', 'remotes.d'),
-+  install_dir: join_paths(sysconfdir_install, 'fwupd', 'remotes.d'),
- )
- endif
-diff --git a/plugins/msr/meson.build b/plugins/msr/meson.build
-index d626c3ad3..5a2f847d5 100644
---- a/plugins/msr/meson.build
-+++ b/plugins/msr/meson.build
-@@ -10,7 +10,7 @@ install_data(['fwupd-msr.conf'],
- endif
- 
- install_data(['msr.conf'],
--  install_dir: join_paths(sysconfdir, 'fwupd')
-+  install_dir: join_paths(sysconfdir_install, 'fwupd')
- )
- shared_module('fu_plugin_msr',
-   fu_hash,
-diff --git a/plugins/redfish/meson.build b/plugins/redfish/meson.build
-index 95606e478..e5355e520 100644
---- a/plugins/redfish/meson.build
-+++ b/plugins/redfish/meson.build
-@@ -43,7 +43,7 @@ shared_module('fu_plugin_redfish',
- )
- 
- install_data(['redfish.conf'],
--  install_dir: join_paths(sysconfdir, 'fwupd'),
-+  install_dir: join_paths(sysconfdir_install, 'fwupd'),
- )
- 
- if get_option('tests')
-diff --git a/plugins/thunderbolt/meson.build b/plugins/thunderbolt/meson.build
-index 5f8ffbf90..9ba323e75 100644
---- a/plugins/thunderbolt/meson.build
-+++ b/plugins/thunderbolt/meson.build
-@@ -32,7 +32,7 @@ fu_plugin_thunderbolt = shared_module('fu_plugin_thunderbolt',
- )
- 
- install_data(['thunderbolt.conf'],
--  install_dir: join_paths(sysconfdir, 'fwupd')
-+  install_dir: join_paths(sysconfdir_install, 'fwupd')
- )
- # we use functions from 2.52 in the tests
- if get_option('tests') and run_sanitize_unsafe_tests and umockdev.found() and gio.version().version_compare('>= 2.52')
-diff --git a/plugins/uefi-capsule/meson.build b/plugins/uefi-capsule/meson.build
-index ef38dc03e..78ff65e1d 100644
---- a/plugins/uefi-capsule/meson.build
-+++ b/plugins/uefi-capsule/meson.build
-@@ -20,7 +20,7 @@ if host_machine.system() == 'linux'
-     output: '35_fwupd',
-     configuration: con2,
-     install: true,
--    install_dir: join_paths(sysconfdir, 'grub.d')
-+    install_dir: join_paths(sysconfdir_install, 'grub.d')
-   )
- elif host_machine.system() == 'freebsd'
-   backend_srcs += 'fu-uefi-backend-freebsd.c'
-@@ -110,7 +110,7 @@ if get_option('compat_cli') and get_option('man')
- endif
- 
- install_data(['uefi_capsule.conf'],
--  install_dir: join_paths(sysconfdir, 'fwupd')
-+  install_dir: join_paths(sysconfdir_install, 'fwupd')
- )
- 
- # add all the .po files as inputs to watch
diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
index 66cfbef940bf..7e24de97a268 100644
--- a/pkgs/os-specific/linux/firmware/fwupd/default.nix
+++ b/pkgs/os-specific/linux/firmware/fwupd/default.nix
@@ -2,7 +2,6 @@
 
 { stdenv
 , lib
-, fetchurl
 , fetchFromGitHub
 , gi-docgen
 , pkg-config
@@ -52,12 +51,16 @@
 , libmbim
 , libcbor
 , xz
+
+, breakpointHook
+, ripgrep
 }:
 
 let
   python = python3.withPackages (p: with p; [
     pygobject3
     setuptools
+    markdown
   ]);
 
   isx86 = stdenv.hostPlatform.isx86;
@@ -85,13 +88,13 @@ let
 
   test-firmware =
     let
-      version = "unstable-2021-11-02";
+      version = "unstable-2022-04-02";
       src = fetchFromGitHub {
         name = "fwupd-test-firmware-${version}";
         owner = "fwupd";
         repo = "fwupd-test-firmware";
-        rev = "aaa2f9fd68a40684c256dd85b86093cba38ffd9d";
-        sha256 = "Slk7CNfkmvmOh3WtIBkPs3NYT96co6i8PwqcbpeVFgA=";
+        rev = "39954e434d63e20e85870dd1074818f48a0c08b7";
+        hash = "sha256-d4qG3fKyxkfN91AplRYqARFz+aRr+R37BpE450bPxi0=";
         passthru = {
           inherit src version; # For update script
           updateScript = unstableGitUpdater {
@@ -114,16 +117,18 @@ let
 
   self = stdenv.mkDerivation rec {
     pname = "fwupd";
-    version = "1.8.4";
+    version = "1.8.7";
 
     # libfwupd goes to lib
     # daemon, plug-ins and libfwupdplugin go to out
     # CLI programs go to out
     outputs = [ "out" "lib" "dev" "devdoc" "man" "installedTests" ];
 
-    src = fetchurl {
-      url = "https://people.freedesktop.org/~hughsient/releases/fwupd-${version}.tar.xz";
-      sha256 = "sha256-rfoHQ0zcKexBxA/vRg6Nlwlj/gx+hJ3sfzkyrbFh+IY=";
+    src = fetchFromGitHub {
+      owner = pname;
+      repo = pname;
+      rev = version;
+      hash = "sha256-XywBv+d4rG25KxzkZ6xzxIYbNO2Fj5j7xLfSEGBl6Fc=";
     };
 
     patches = [
@@ -132,18 +137,18 @@ let
       # Let’s install the files to $prefix/etc
       # while still reading them from /etc.
       # NixOS module for fwupd will take take care of copying the files appropriately.
-      ./add-option-for-installation-sysconfdir.patch
+      ./0001-nixos-add-option-for-installation-sysconfdir.patch
 
       # Install plug-ins and libfwupdplugin to $out output,
       # they are not really part of the library.
-      ./install-fwupdplugin-to-out.patch
+      ./0002-nixos-install-fwupdplugin-to-out.patch
 
       # Installed tests are installed to different output
       # we also cannot have fwupd-tests.conf in $out/etc since it would form a cycle.
-      ./installed-tests-path.patch
+      ./0003-nixos-introduce-installed_test_prefix.patch
 
       # EFI capsule is located in fwupd-efi now.
-      ./efi-app-path.patch
+      ./0004-nixos-get-efi-app-from-fwupd-efi.patch
     ];
 
     nativeBuildInputs = [
@@ -161,6 +166,9 @@ let
       python
       wrapGAppsNoGuiHook
       vala
+
+      breakpointHook
+      ripgrep
     ];
 
     buildInputs = [
@@ -210,8 +218,6 @@ let
       "-Dsysconfdir_install=${placeholder "out"}/etc"
       "-Defi_os_dir=nixos"
       "-Dplugin_modem_manager=enabled"
-      # Requires Meson 0.63
-      "-Dgresource_quirks=disabled"
 
       # We do not want to place the daemon into lib (cyclic reference)
       "--libexecdir=${placeholder "out"}/libexec"
@@ -232,8 +238,7 @@ let
     # TODO: wrapGAppsHook wraps efi capsule even though it is not ELF
     dontWrapGApps = true;
 
-    # /etc/os-release not available in sandbox
-    # doCheck = true;
+    doCheck = true;
 
     # Environment variables
 
@@ -254,16 +259,15 @@ let
     postPatch = ''
       patchShebangs \
         contrib/generate-version-script.py \
-        meson_post_install.sh \
         po/test-deps
 
-      # This checks a version of a dependency of gi-docgen but gi-docgen is self-contained in Nixpkgs.
-      echo "Clearing docs/test-deps.py"
-      test -f docs/test-deps.py
-      echo > docs/test-deps.py
-
       substituteInPlace data/installed-tests/fwupdmgr-p2p.sh \
         --replace "gdbus" ${glib.bin}/bin/gdbus
+
+      # patch-out broken tests that need /etc/machine-id
+      sed -i 's/test(.*)//' plugins/lenovo-thinklmi/meson.build
+      sed -i 's/test(.*)//' plugins/synaptics-mst/meson.build
+      sed -i 's/test(.*)//' src/meson.build
     '';
 
     preBuild = ''
diff --git a/pkgs/os-specific/linux/firmware/fwupd/efi-app-path.patch b/pkgs/os-specific/linux/firmware/fwupd/efi-app-path.patch
deleted file mode 100644
index afee6d9f61ea..000000000000
--- a/pkgs/os-specific/linux/firmware/fwupd/efi-app-path.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/meson.build b/meson.build
-index b91dd037..01d70a61 100644
---- a/meson.build
-+++ b/meson.build
-@@ -413,7 +413,7 @@ if build_standalone and efiboot.found() and efivar.found()
-     conf.set('HAVE_EFI_TIME_T', '1')
-   endif
- 
--  efi_app_location = join_paths(libexecdir, 'fwupd', 'efi')
-+  efi_app_location = join_paths(dependency('fwupd-efi').get_pkgconfig_variable('prefix'), 'libexec', 'fwupd', 'efi')
-   conf.set_quoted('EFI_APP_LOCATION', efi_app_location)
- 
-   if host_cpu == 'x86'
diff --git a/pkgs/os-specific/linux/firmware/fwupd/install-fwupdplugin-to-out.patch b/pkgs/os-specific/linux/firmware/fwupd/install-fwupdplugin-to-out.patch
deleted file mode 100644
index f3369b6e1333..000000000000
--- a/pkgs/os-specific/linux/firmware/fwupd/install-fwupdplugin-to-out.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-diff --git a/libfwupdplugin/meson.build b/libfwupdplugin/meson.build
-index 1afa28e1..3da81d30 100644
---- a/libfwupdplugin/meson.build
-+++ b/libfwupdplugin/meson.build
-@@ -220,7 +220,8 @@ fwupdplugin = library(
-   ],
-   link_args: cc.get_supported_link_arguments([vflag]),
-   link_depends: fwupdplugin_mapfile,
--  install: true
-+  install: true,
-+  install_dir: bindir / '..' / 'lib',
- )
- 
- fwupdplugin_pkgg = import('pkgconfig')
-@@ -280,7 +281,8 @@ if introspection.allowed()
-       girtargets,
-       fwupd_gir[0],
-     ],
--    install: true
-+    install: true,
-+    install_dir_typelib: bindir / '..' / 'lib' / 'girepository-1.0',
-   )
- 
-   # Verify the map file is correct -- note we can't actually use the generated
-diff --git a/meson.build b/meson.build
-index b91dd037..f97b4c26 100644
---- a/meson.build
-+++ b/meson.build
-@@ -504,7 +504,7 @@ if build_standalone
- if host_machine.system() == 'windows'
-   plugin_dir = 'fwupd-plugins-@0@'.format(libfwupdplugin_lt_current)
- else
--  plugin_dir = join_paths(libdir, 'fwupd-plugins-@0@'.format(libfwupdplugin_lt_current))
-+  plugin_dir = join_paths(bindir, '..', 'lib', 'fwupd-plugins-@0@'.format(libfwupdplugin_lt_current))
- endif
- conf.set_quoted('FWUPD_PLUGINDIR', plugin_dir)
- endif
diff --git a/pkgs/os-specific/linux/firmware/fwupd/installed-tests-path.patch b/pkgs/os-specific/linux/firmware/fwupd/installed-tests-path.patch
deleted file mode 100644
index 49bca65d9c60..000000000000
--- a/pkgs/os-specific/linux/firmware/fwupd/installed-tests-path.patch
+++ /dev/null
@@ -1,59 +0,0 @@
-diff --git a/data/installed-tests/meson.build b/data/installed-tests/meson.build
-index b8ec916f..38209b36 100644
---- a/data/installed-tests/meson.build
-+++ b/data/installed-tests/meson.build
-@@ -83,5 +83,5 @@ configure_file(
-   output : 'fwupd-tests.conf',
-   configuration : con2,
-   install: true,
--  install_dir: join_paths(sysconfdir, 'fwupd', 'remotes.d'),
-+  install_dir: join_paths(get_option('installed_test_prefix'), 'etc', 'fwupd', 'remotes.d'),
- )
-diff --git a/meson.build b/meson.build
-index b91dd037..d7e20b18 100644
---- a/meson.build
-+++ b/meson.build
-@@ -188,8 +188,8 @@ else
-   datadir = join_paths(prefix, get_option('datadir'))
-   sysconfdir = join_paths(prefix, get_option('sysconfdir'))
-   localstatedir = join_paths(prefix, get_option('localstatedir'))
--  installed_test_bindir = join_paths(libexecdir, 'installed-tests', meson.project_name())
--  installed_test_datadir = join_paths(datadir, 'installed-tests', meson.project_name())
-+  installed_test_bindir = join_paths(get_option('installed_test_prefix'), 'libexec', 'installed-tests', meson.project_name())
-+  installed_test_datadir = join_paths(get_option('installed_test_prefix'), 'share', 'installed-tests', meson.project_name())
-   daemon_dir = join_paths(libexecdir, 'fwupd')
- endif
- mandir = join_paths(prefix, get_option('mandir'))
-@@ -492,6 +492,7 @@ gnome = import('gnome')
- i18n = import('i18n')
- 
- conf.set_quoted('FWUPD_PREFIX', prefix)
-+conf.set_quoted('FWUPD_INSTALLED_TEST_PREFIX', get_option('installed_test_prefix'))
- conf.set_quoted('FWUPD_BINDIR', bindir)
- conf.set_quoted('FWUPD_LIBDIR', libdir)
- conf.set_quoted('FWUPD_LIBEXECDIR', libexecdir)
-diff --git a/meson_options.txt b/meson_options.txt
-index d00038db..be1c45b4 100644
---- a/meson_options.txt
-+++ b/meson_options.txt
-@@ -56,6 +56,7 @@ option('systemd', type : 'feature', description : 'systemd support', deprecated:
- option('systemd_unit_user', type : 'string', description : 'User account to use for fwupd-refresh.service (empty for DynamicUser)')
- option('systemd_root_prefix', type: 'string', value: '', description: 'Directory to base systemd’s installation directories on')
- option('elogind', type : 'feature', description : 'elogind support', deprecated: {'true': 'enabled', 'false': 'disabled'})
-+option('installed_test_prefix', type: 'string', description: 'Prefix for installed tests')
- option('tests', type : 'boolean', value : true, description : 'enable tests')
- option('soup_session_compat', type : 'boolean', value : true, description : 'enable SoupSession runtime compatibility support')
- option('curl', type : 'feature', description : 'libcurl support', deprecated: {'true': 'enabled', 'false': 'disabled'})
-diff --git a/plugins/redfish/fu-self-test.c b/plugins/redfish/fu-self-test.c
-index 4d19e560..91cfaa61 100644
---- a/plugins/redfish/fu-self-test.c
-+++ b/plugins/redfish/fu-self-test.c
-@@ -27,7 +27,7 @@ fu_test_is_installed_test(void)
- 	const gchar *builddir = g_getenv("G_TEST_BUILDDIR");
- 	if (builddir == NULL)
- 		return FALSE;
--	return g_str_has_prefix(builddir, FWUPD_PREFIX);
-+	return g_str_has_prefix(builddir, FWUPD_INSTALLED_TEST_PREFIX);
- }
- 
- static void
