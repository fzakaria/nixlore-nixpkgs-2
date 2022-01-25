From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbgpd: 6.8 -> 7.2
Date: Tue, 25 Jan 2022 16:48:40 +0000
Message-ID: <156734.patch.9a8348818dea@nixpkgs.nixlore.dev>
In-Reply-To: <156734@nixpkgs.nixlore.dev>
References: <156734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156734/commits/9a8348818deaed723bceb8c4ea0de689ec494962
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Switch to using distribution tarballs
- Explicitly specify configuration directory, and run state directory,
  otherwise it defaults to prefix based directory
- Remove now unneeded autotools dependencies
- Add a patch to install sample configuration in docdir, and prevent
  creation of unneeded paths
---
 pkgs/servers/openbgpd/default.nix          | 43 ++++++----------------
 pkgs/servers/openbgpd/openbgpd-paths.patch | 25 +++++++++++++
 2 files changed, 37 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/servers/openbgpd/openbgpd-paths.patch

diff --git a/pkgs/servers/openbgpd/default.nix b/pkgs/servers/openbgpd/default.nix
index 20b8699aef54..13b2a10f1557 100644
--- a/pkgs/servers/openbgpd/default.nix
+++ b/pkgs/servers/openbgpd/default.nix
@@ -1,39 +1,20 @@
-{ lib, stdenv, fetchFromGitHub, autoconf, automake, libtool, m4, bison }:
+{ lib, stdenv, fetchurl, bison }:
 
-let
-  openbsd_version =
-    "OPENBSD_6_8"; # This has to be equal to ${src}/OPENBSD_BRANCH
-  openbsd = fetchFromGitHub {
-    name = "portable";
-    owner = "openbgpd-portable";
-    repo = "openbgpd-openbsd";
-    rev = openbsd_version;
-    sha256 = "sha256-vCVK5k4g6aW2z2fg7Kv0uvkX7f34aRc8K2myb3jjl6w=";
-  };
-in stdenv.mkDerivation rec {
-  pname = "opengpd";
-  version = "6.8p0";
+stdenv.mkDerivation rec {
+  pname = "openbgpd";
+  version = "7.2";
 
-  src = fetchFromGitHub {
-    owner = "openbgpd-portable";
-    repo = "openbgpd-portable";
-    rev = version;
-    sha256 = "sha256-TKs6tt/SCWes6kYAGIrSShZgOLf7xKh26xG3Zk7wCCw=";
+  src = fetchurl {
+    url =
+      "https://cdn.openbsd.org/pub/OpenBSD/OpenBGPD/${pname}-${version}.tar.gz";
+    sha256 = "sha256-5PQGEgZ6DJ7kQMwUOOmEW+j1KaaHLjaQ9QjsQChqBYw=";
   };
 
-  nativeBuildInputs = [ autoconf automake libtool m4 bison ];
+  patches = [ ./openbgpd-paths.patch ];
+
+  configureFlags = [ "--with-runstatedir=/run" "--sysconfdir=/etc" ];
 
-  preConfigure = ''
-    mkdir ./openbsd
-    cp -r ${openbsd}/* ./openbsd/
-    chmod -R +w ./openbsd
-    openbsd_version=$(cat ./OPENBSD_BRANCH)
-    if [ "$openbsd_version" != "${openbsd_version}" ]; then
-      echo "OPENBSD VERSION does not match"
-      exit 1
-    fi
-    ./autogen.sh
-  '';
+  nativeBuildInputs = [ bison ];
 
   meta = with lib; {
     description =
diff --git a/pkgs/servers/openbgpd/openbgpd-paths.patch b/pkgs/servers/openbgpd/openbgpd-paths.patch
new file mode 100644
index 000000000000..3c35df23578e
--- /dev/null
+++ b/pkgs/servers/openbgpd/openbgpd-paths.patch
@@ -0,0 +1,25 @@
+--- openbgpd-7.2/Makefile.in.orig	2022-01-24 19:42:47.610745455 +0530
++++ openbgpd-7.2/Makefile.in	2022-01-24 19:44:43.554761826 +0530
+@@ -822,17 +822,14 @@
+ 
+ 
+ install-data-hook:
+-	@if [ ! -d "$(DESTDIR)$(runstatedir)" ]; then \
+-		$(INSTALL) -m 755 -d "$(DESTDIR)$(runstatedir)"; \
++	@if [ ! -d "$(DESTDIR)$(docdir)" ]; then \
++		$(INSTALL) -m 755 -d "$(DESTDIR)$(docdir)"; \
+ 	fi
+-	@if [ ! -d "$(DESTDIR)$(sysconfdir)" ]; then \
+-		$(INSTALL) -m 755 -d "$(DESTDIR)$(sysconfdir)"; \
+-	fi
+-	@if [ ! -f "$(DESTDIR)$(sysconfdir)/bgpd.conf" ]; then \
+-		$(INSTALL) -m 644 "$(srcdir)/bgpd.conf" "$(DESTDIR)$(sysconfdir)/bgpd.conf"; \
++	@if [ ! -f "$(DESTDIR)$(docdir)/bgpd.conf" ]; then \
++		$(INSTALL) -m 644 "$(srcdir)/bgpd.conf" "$(DESTDIR)$(docdir)/bgpd.conf"; \
+ 	else \
+ 		echo; \
+-		echo " $(DESTDIR)$(sysconfdir)/bgpd.conf already exists, install will not overwrite"; \
++		echo " $(DESTDIR)$(docdir)/bgpd.conf already exists, install will not overwrite"; \
+ 	fi
+ 
+ uninstall-local:
