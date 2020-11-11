From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus-static: Add static dependencies to LDFLAGS
Date: Wed, 11 Nov 2020 12:28:09 +0000
Message-ID: <103443.patch.b5c265e19529@nixpkgs.nixlore.dev>
In-Reply-To: <103443@nixpkgs.nixlore.dev>
References: <103443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103443/commits/b5c265e19529582ccc907208d391ccc51bb58b8f
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/dbus/default.nix | 9 +++++++--
 pkgs/top-level/static.nix                   | 3 ---
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
index 376fe9f64eec..c3f804acb20f 100644
--- a/pkgs/development/libraries/dbus/default.nix
+++ b/pkgs/development/libraries/dbus/default.nix
@@ -13,6 +13,10 @@
 , docbook_xml_dtd_44
 , docbook-xsl-nons
 , xmlto
+
+, libxcb
+, libXau
+, libXdmcp
 }:
 
 assert
@@ -80,13 +84,14 @@ stdenv.mkDerivation rec {
     "--with-system-socket=/run/dbus/system_bus_socket"
     "--with-systemdsystemunitdir=${placeholder ''out''}/etc/systemd/system"
     "--with-systemduserunitdir=${placeholder ''out''}/etc/systemd/user"
-  ] ++ lib.optional (!x11Support) "--without-x";
+  ] ++ [ (if x11Support then "--with-x" else "--without-x") ];
 
   # Enable X11 autolaunch support in libdbus. This doesn't actually depend on X11
   # (it just execs dbus-launch in dbus.tools), contrary to what the configure script demands.
   # problems building without x11Support so disabled in that case for now
   NIX_CFLAGS_COMPILE = lib.optionalString x11Support "-DDBUS_ENABLE_X11_AUTOLAUNCH=1";
-  NIX_CFLAGS_LINK = lib.optionalString (!stdenv.isDarwin) "-Wl,--as-needed";
+  NIX_CFLAGS_LINK = (lib.optionalString (!stdenv.isDarwin) "-Wl,--as-needed")
+    + (lib.optionalString stdenv.hostPlatform.isStatic " -lX11 -lxcb -lXau -lXdmcp");
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index 865e5cf2900e..065018f4ba2f 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -287,9 +287,6 @@ in {
   libexecinfo = super.libexecinfo.override { enableShared = false; };
 
   xorg = super.xorg.overrideScope' (xorgself: xorgsuper: {
-    libX11 = xorgsuper.libX11.overrideAttrs (attrs: {
-      depsBuildBuild = attrs.depsBuildBuild ++ [ (self.buildPackages.stdenv.cc.libc.static or null) ];
-    });
     xauth = xorgsuper.xauth.overrideAttrs (attrs: {
       # missing transitive dependencies
       preConfigure = attrs.preConfigure or "" + ''
