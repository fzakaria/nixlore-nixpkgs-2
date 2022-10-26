From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Harfbuzz's CMake config uses the wrong path
Date: Wed, 26 Oct 2022 17:15:35 +0000
Message-ID: <180054.c1292357138@nixpkgs.nixlore.dev>
In-Reply-To: <180054@nixpkgs.nixlore.dev>
References: <180054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180054#issuecomment-1292357138
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found a potential clean solution, this patch applies to harfbuzz. Meson has a path join operator, which I made it use instead of the plain string concat operation:

```patch
diff -Naur result/src/meson.build src/src/meson.build
--- a/src/meson.build   1970-01-01 01:00:01.000000000 +0100
+++ b/src/meson.build   2022-10-26 19:05:09.699922047 +0200
@@ -651,8 +651,8 @@
 have_gobject = conf.get('HAVE_GOBJECT', 0) == 1
 
 cmake_config = configuration_data()
-cmake_config.set('libdir', '${prefix}/@0@'.format(get_option('libdir')))
-cmake_config.set('includedir', '${prefix}/@0@'.format(get_option('includedir')))
+cmake_config.set('libdir', '${prefix}' / '@0@'.format(get_option('libdir')))
+cmake_config.set('includedir', '${prefix}' / '@0@'.format(get_option('includedir')))
 cmake_config.set('HB_LIBTOOL_VERSION_INFO', hb_libtool_version_info)
 cmake_config.set('have_gobject', '@0@'.format(have_gobject))
 configure_file(input: 'harfbuzz-config.cmake.in',
```

Going to see if I can upstream it.

(the same change for libdir just for consistency, it isn't technically needed)

EDIT: Nope, this doesn't work yet. There must be something similar going on somewhere else still.
