From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Sat, 03 Oct 2020 15:33:26 +0000
Message-ID: <98316.c703121571@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-703121571
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The main point of `sysconfig_install` is that if we miss some place where `sysconfig` is used, the installation will fail and let us know.

Maybe meson is so awesome that it shouldn't be that hard? @jtojnar it's hard for me to imagine a patch to meson that will (perhaps in future releases?) make the installation fail, and hence notify us that we should update the patch. For instance, with this patch to gdm, it still builds, but I didn't test it in runtime:

```diff
diff --git i/data/meson.build w/data/meson.build
index 05a20117..ac953253 100644
--- i/data/meson.build
+++ w/data/meson.build
@@ -11,7 +11,7 @@ foreach file : [ 'Init', 'PreSession', 'PostSession' ]
   )
 
   install_data(generated_file,
-    install_dir: gdmconfdir / file,
+    install_dir: gdm_install_confdir / file,
     install_mode: 'rwxr-xr-x',
     rename: 'Default'
   )
@@ -20,7 +20,7 @@ endforeach
 install_data('PostLogin',
   rename: 'Default.sample',
   install_mode: 'rwxr-xr-x',
-  install_dir: gdmconfdir / 'PostLogin',
+  install_dir: gdm_install_confdir / 'PostLogin',
 )
 
 # gdm.conf
@@ -215,6 +215,6 @@ if get_option('gdm-xsession')
       'libexecdir': gdm_prefix / get_option('libexecdir'),
       'XSESSION_SHELL': get_option('solaris')? '/bin/ksh' : '/bin/sh',
     },
-    install_dir: gdmconfdir,
+    install_dir: gdm_install_confdir,
   )
 endif
diff --git i/meson.build w/meson.build
index 7e336bfa..27edc317 100644
--- i/meson.build
+++ w/meson.build
@@ -15,7 +15,9 @@ cc = meson.get_compiler('c')
 # Options
 gdm_prefix = get_option('prefix')
 
-gdmconfdir = (get_option('sysconfsubdir') == '')? gdm_prefix / get_option('sysconfdir') : gdm_prefix / get_option('sysconfdir') / get_option('sysconfsubdir')
+gdm_install_confdir = (get_option('sysconfsubdir') == '')? gdm_prefix / get_option('sysconfdir') : gdm_prefix / get_option('sysconfdir') / get_option('sysconfsubdir')
+# TODO: Should this be an option?
+gdmconfdir = '/etc'
 dmconfdir = (get_option('dmconfdir') != '')? get_option('dmconfdir') : gdm_prefix / get_option('sysconfdir') / 'dm'
 udev_dir = get_option('udev-dir')
 at_spi_registryd_dir = (get_option('at-spi-registryd-dir') != '')? get_option('at-spi-registryd-dir') : gdm_prefix / get_option('libexecdir')
@@ -23,7 +25,7 @@ lang_config_file = (get_option('lang-file') != '')? get_option('lang-file') : gd
 pam_mod_dir = (get_option('pam-mod-dir') != '')? get_option('pam-mod-dir') : gdm_prefix / get_option('libdir') / 'security'
 dbus_sys_dir = (get_option('dbus-sys') != '')? get_option('dbus-sys') : get_option('sysconfdir') / 'dbus-1' / 'system.d'
 gdm_defaults_conf = (get_option('defaults-conf') != '')? get_option('defaults-conf') : gdm_prefix / get_option('datadir') / 'gdm' / 'defaults.conf'
-gdm_custom_conf = (get_option('custom-conf') != '')? get_option('custom-conf') : gdmconfdir / 'custom.conf'
+gdm_custom_conf = (get_option('custom-conf') != '')? get_option('custom-conf') : gdm_install_confdir / 'custom.conf'
 gdm_runtime_conf = (get_option('runtime-conf') != '')? get_option('runtime-conf') : gdm_custom_conf
 gnome_settings_daemon_dir = (get_option('gnome-settings-daemon-dir') != '')? get_option('gnome-settings-daemon-dir') : gdm_prefix / get_option('libexecdir')
 check_accelerated_dir = (get_option('check-accelerated-dir') != '')? get_option('check-accelerated-dir') : gdm_prefix / get_option('libexecdir')
@@ -284,7 +286,8 @@ summary({
     'logdir': get_option('log-dir'),
     'System DBus': dbus_sys_dir,
     'DM conf': dmconfdir,
-    'GDM conf': gdmconfdir,
+    'GDM Install conf directory': gdm_install_confdir,
+    'GDM Runtime conf directory': gdmconfdir,
     'GDM Screenshot ': gdm_screenshot_dir,
     'GDM Xauth': gdm_xauth_dir,
     'GDM RanOnceMarker': ran_once_marker_dir,

```

But it's more of an "options' renaming" rather then changing their meaning...
