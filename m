From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] realmd: init at 0.17.0
Date: Sun, 27 Jun 2021 21:45:31 +0000
Message-ID: <128464.patch.2fa36747513a@nixpkgs.nixlore.dev>
In-Reply-To: <128464@nixpkgs.nixlore.dev>
References: <128464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128464/commits/2fa36747513a89be4e628bae1707829e38db3b12
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/os-specific/linux/realmd/default.nix     | 71 +++++++++++++++++++
 .../linux/realmd/remove-distro-and-fhs.patch  | 14 ++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 87 insertions(+)
 create mode 100644 pkgs/os-specific/linux/realmd/default.nix
 create mode 100644 pkgs/os-specific/linux/realmd/remove-distro-and-fhs.patch

diff --git a/pkgs/os-specific/linux/realmd/default.nix b/pkgs/os-specific/linux/realmd/default.nix
new file mode 100644
index 000000000000..b99686c50193
--- /dev/null
+++ b/pkgs/os-specific/linux/realmd/default.nix
@@ -0,0 +1,71 @@
+{ lib, stdenv
+, autoreconfHook
+, docbook_xml_dtd_412
+, docbook_xml_dtd_42
+, docbook_xml_dtd_43
+, docbook_xsl
+, fetchFromGitLab
+, glib
+, intltool
+, libkrb5
+, libtool
+, libxslt
+, openldap
+, pkg-config
+, polkit
+, systemd
+, xmlto
+}:
+# doc-related (--disable-doc): docbook_xml_dtd_412 docbook_xml_dtd_42 docbook_xml_dtd_43 docbook_xsl libxslt xmlto
+
+stdenv.mkDerivation rec {
+  pname = "realmd";
+  version = "0.17.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = pname;
+    repo = pname;
+    rev = version;
+    sha256 = "1c6q2a86kk2f1akzc36nh52hfwsmmc0mbp6ayyjxj4zsyk9zx5bf";
+  };
+
+  # service/Makefile.am expects to find the file "service/realmd-NixOS.conf", which:
+  # - isn't provided by upstream
+  # - doesn't make sense in this context and should rather be provided by a module configuring the realmd service
+  # don't install "/var/cache" and "/var/lib" which should be provided by the service unit at runtime
+  patches = [ ./remove-distro-and-fhs.patch ];
+
+  configureFlags = [
+    "--with-distro=NixOS"
+    "--with-systemd-unit-dir=${placeholder "out"}/lib/systemd/system"
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    docbook_xml_dtd_412
+    docbook_xml_dtd_42
+    docbook_xml_dtd_43
+    docbook_xsl
+  ];
+
+  buildInputs = [
+    glib
+    intltool
+    libkrb5
+    libxslt
+    openldap
+    pkg-config
+    polkit
+    systemd
+    xmlto
+  ];
+
+  meta = with lib; {
+    homepage = "https://gitlab.freedesktop.org/realmd/realmd";
+    description = "Service + helpers for configuring Kerberos, AD-membership and other online identities";
+    platforms = platforms.linux;
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ eliasp ];
+  };
+}
diff --git a/pkgs/os-specific/linux/realmd/remove-distro-and-fhs.patch b/pkgs/os-specific/linux/realmd/remove-distro-and-fhs.patch
new file mode 100644
index 000000000000..d653060e51f2
--- /dev/null
+++ b/pkgs/os-specific/linux/realmd/remove-distro-and-fhs.patch
@@ -0,0 +1,14 @@
+diff --git a/service/Makefile.am b/service/Makefile.am
+index c17bf3b..954ce59 100644
+--- a/service/Makefile.am
++++ b/service/Makefile.am
+@@ -135,9 +135,6 @@ realmd_LDADD = \
+ # Install and uninstall the config for this distro
+ install-service:
+ 	$(INSTALL_PROGRAM) -d $(DESTDIR)$(privatedir)
+-	$(INSTALL_PROGRAM) -d $(DESTDIR)$(localstatedir)/lib/realmd
+-	$(INSTALL_PROGRAM) -d $(DESTDIR)$(cachedir)
+-	$(INSTALL_DATA) $(srcdir)/service/realmd-$(DISTRO).conf $(DESTDIR)$(privatedir)/realmd-distro.conf
+ uninstall-service:
+ 	rm -f $(DESTDIR)$(privatedir)/realmd-distro.conf
+ 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d31c80ac4104..759e6c63684a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8722,6 +8722,8 @@ with pkgs;
 
   qt-box-editor = libsForQt5.callPackage ../applications/misc/qt-box-editor { };
 
+  realmd = callPackage ../os-specific/linux/realmd { };
+
   recutils = callPackage ../tools/misc/recutils { };
 
   recoll = libsForQt5.callPackage ../applications/search/recoll { };
