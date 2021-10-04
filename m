From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon should manage user session with systemd
Date: Mon, 04 Oct 2021 02:12:30 +0000
Message-ID: <101817.c933089873@nixpkgs.nixlore.dev>
In-Reply-To: <101817@nixpkgs.nixlore.dev>
References: <101817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101817#issuecomment-933089873
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like you need to pull in the systemd development libraries as a build dependency.

@davidmhewitt Thanks for your reply! I just did some experiments on this. I am not sure, but I think we have libsystemd as build dependency. I think I figured out a solution to this:

```patch
diff --git a/meson.build b/meson.build
index 0ae9bceb..72983405 100644
--- a/meson.build
+++ b/meson.build
@@ -99,7 +99,7 @@ m_dep = cc.find_library('m', required: false)
 posix_dep = vala.find_library('posix', required: false)
 gexiv2_dep = dependency('gexiv2')
 if get_option('systemd')
-    systemd_dep = cc.find_library('libsystemd', required: false)
+    systemd_dep = dependency('libsystemd')
 endif
 
 mutter_dep = []
@@ -163,6 +163,10 @@ endif
 
 mutter_typelib_dir = libmutter_dep.get_pkgconfig_variable('typelibdir')
 
+if get_option('systemd')
+    vala_flags += ['--define', 'WITH_SYSTEMD']
+endif
+
 add_project_arguments(vala_flags, language: 'vala')
 add_project_link_arguments(['-Wl,-rpath,@0@'.format(mutter_typelib_dir)], language: 'c')
 
@@ -170,7 +174,6 @@ gala_base_dep = [canberra_dep, glib_dep, gobject_dep, gio_dep, gmodule_dep, gee_
 
 if get_option('systemd')
     gala_base_dep += systemd_dep
-    vala_flags += ['--define', 'WITH_SYSTEMD']
 endif
 
 subdir('data')
diff --git a/vapi/systemd.vapi b/vapi/libsystemd.vapi
similarity index 100%
rename from vapi/systemd.vapi
rename to vapi/libsystemd.vapi
```

I guess to make the `WITH_SYSTEMD` block work, we need to move `vala_flags += ['--define', 'WITH_SYSTEMD']` above `add_project_arguments(vala_flags, language: 'vala')` and also I changed `cc.find_library('libsystemd', required: false)` to `dependency('libsystemd')` so pkg-config can discover this (I guess).

Everything is working now (the desktop launches without `--builtin`), thanks!

### Update

I opened a upstream PR for this: https://github.com/elementary/gala/pull/1265
