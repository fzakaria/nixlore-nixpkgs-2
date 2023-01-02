From: "Wanja Zaeske" <wanja.zaeske@dlr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] talloc: 2.3.3 -> 2.3.4
Date: Mon, 02 Jan 2023 09:47:58 +0000
Message-ID: <208726.patch.aa6dbd810668@nixpkgs.nixlore.dev>
In-Reply-To: <208726@nixpkgs.nixlore.dev>
References: <208726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208726/commits/aa6dbd81066847a3de2116c82353fac9648e9b03
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this also addresses an issue with the initialization of `talloc` for `sssd`/
`samba` that was discussed in https://github.com/NixOS/nixpkgs/issues/205859
---
 pkgs/development/libraries/talloc/default.nix  | 13 +++++++++++--
 .../talloc/talloc-deterministic.patch          | 18 ++++++++++++++++++
 .../4.x-fix-talloc-magic-randomization.patch   | 18 ++++++++++++++++++
 pkgs/servers/samba/4.x.nix                     |  1 +
 4 files changed, 48 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/libraries/talloc/talloc-deterministic.patch
 create mode 100644 pkgs/servers/samba/4.x-fix-talloc-magic-randomization.patch

diff --git a/pkgs/development/libraries/talloc/default.nix b/pkgs/development/libraries/talloc/default.nix
index fb52f75f8c10..2b7d086eae89 100644
--- a/pkgs/development/libraries/talloc/default.nix
+++ b/pkgs/development/libraries/talloc/default.nix
@@ -13,13 +13,17 @@
 
 stdenv.mkDerivation rec {
   pname = "talloc";
-  version = "2.3.3";
+  version = "2.3.4";
 
   src = fetchurl {
     url = "mirror://samba/talloc/${pname}-${version}.tar.gz";
-    sha256 = "sha256-a+lbI2i9CvHEzXqIFG62zuoY5Gw//JMwv2JitA0diqo=";
+    sha256 = "sha256-F5+eviZeZ+SrLCbK0rfeS2p3xsIS+WaQM4KGnwa+ZQU=";
   };
 
+  patches = [
+    ./talloc-deterministic.patch
+  ];
+
   nativeBuildInputs = [
     pkg-config
     python3
@@ -37,6 +41,11 @@ stdenv.mkDerivation rec {
     libxcrypt
   ];
 
+  preConfigure = ''
+    export PKGCONFIG="$PKG_CONFIG"
+    export PYTHONHASHSEED=1
+  '';
+
   wafPath = "buildtools/bin/waf";
 
   wafConfigureFlags = [
diff --git a/pkgs/development/libraries/talloc/talloc-deterministic.patch b/pkgs/development/libraries/talloc/talloc-deterministic.patch
new file mode 100644
index 000000000000..7bc5dd874d80
--- /dev/null
+++ b/pkgs/development/libraries/talloc/talloc-deterministic.patch
@@ -0,0 +1,18 @@
+--- a/talloc.c    2022-12-30 20:18:37
++++ b/talloc.c.new        2022-12-30 20:18:53
+@@ -387,13 +387,6 @@
+ }
+
+ #ifdef HAVE_CONSTRUCTOR_ATTRIBUTE
+-#define CONSTRUCTOR __attribute__((constructor))
+-#elif defined(HAVE_PRAGMA_INIT)
+-#define CONSTRUCTOR
+-#pragma init (talloc_lib_init)
+-#endif
+-#if defined(HAVE_CONSTRUCTOR_ATTRIBUTE) || defined(HAVE_PRAGMA_INIT)
+-void talloc_lib_init(void) CONSTRUCTOR;
+ void talloc_lib_init(void)
+ {
+        uint32_t random_value;
+
+
diff --git a/pkgs/servers/samba/4.x-fix-talloc-magic-randomization.patch b/pkgs/servers/samba/4.x-fix-talloc-magic-randomization.patch
new file mode 100644
index 000000000000..24a9c5e57f33
--- /dev/null
+++ b/pkgs/servers/samba/4.x-fix-talloc-magic-randomization.patch
@@ -0,0 +1,18 @@
+--- a/lib/talloc/talloc.c    2022-12-30 20:18:37
++++ b/lib/talloc/talloc.c.new        2022-12-30 20:18:53
+@@ -387,13 +387,6 @@
+ }
+
+ #ifdef HAVE_CONSTRUCTOR_ATTRIBUTE
+-#define CONSTRUCTOR __attribute__((constructor))
+-#elif defined(HAVE_PRAGMA_INIT)
+-#define CONSTRUCTOR
+-#pragma init (talloc_lib_init)
+-#endif
+-#if defined(HAVE_CONSTRUCTOR_ATTRIBUTE) || defined(HAVE_PRAGMA_INIT)
+-void talloc_lib_init(void) CONSTRUCTOR;
+ void talloc_lib_init(void)
+ {
+        uint32_t random_value;
+
+
diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 46867aa19e7f..680bcf674cc4 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -63,6 +63,7 @@ stdenv.mkDerivation rec {
     ./4.x-no-persistent-install-dynconfig.patch
     ./4.x-fix-makeflags-parsing.patch
     ./build-find-pre-built-heimdal-build-tools-in-case-of-.patch
+    ./4.x-fix-talloc-magic-randomization.patch
   ];
 
   nativeBuildInputs = [
