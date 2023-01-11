From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: fix the libexecdir in the pkg-config config file
Date: Wed, 11 Jan 2023 00:38:28 +0000
Message-ID: <210134.c1378082350@nixpkgs.nixlore.dev>
In-Reply-To: <210134@nixpkgs.nixlore.dev>
References: <210134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210134#issuecomment-1378082350
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a few other .pc files from qtbase, aren't they affected by this?
```
lib/pkgconfig/
├── Qt6Concurrent.pc
├── Qt6Core.pc
├── Qt6DBus.pc
├── Qt6Gui.pc
├── Qt6Network.pc
├── Qt6OpenGL.pc
├── Qt6OpenGLWidgets.pc
├── Qt6Platform.pc
├── Qt6PrintSupport.pc
├── Qt6Sql.pc
├── Qt6Test.pc
├── Qt6Widgets.pc
└── Qt6Xml.pc
```
If so, we can patch qtbase as such:
```diff
diff --git a/cmake/PkgConfigLibrary.pc.in b/cmake/PkgConfigLibrary.pc.in
index 9393cec0c5..cc33e21409 100644
--- a/cmake/PkgConfigLibrary.pc.in
+++ b/cmake/PkgConfigLibrary.pc.in
@@ -1,9 +1,9 @@
 prefix=@CMAKE_INSTALL_PREFIX@
 exec_prefix=${prefix}
-bindir=${prefix}/@INSTALL_BINDIR@
-libexecdir=${prefix}/@INSTALL_LIBEXECDIR@
-libdir=${prefix}/@INSTALL_LIBDIR@
-includedir=${prefix}/@INSTALL_INCLUDEDIR@
+bindir=@CMAKE_INSTALL_FULL_BINDIR@
+libexecdir=@CMAKE_INSTALL_FULL_LIBEXECDIR@
+libdir=@CMAKE_INSTALL_FULL_LIBDIR@
+includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
 $<$<BOOL:@contains_mkspecs@>:mkspecsdir=${prefix}/@INSTALL_MKSPECSDIR@>
 $<1: >
 Name: @pkgconfig_name@
```
(not that mkspecsdir is still broken, they are moved to $dev as well)
