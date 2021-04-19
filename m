From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] ocf-resource-agents: init
Date: Mon, 19 Apr 2021 21:24:56 +0000
Message-ID: <119904.patch.fa33850257f4@nixpkgs.nixlore.dev>
In-Reply-To: <119904@nixpkgs.nixlore.dev>
References: <119904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119904/commits/fa33850257f459212bf6f327d7283d8920aea80b
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/logging/pacemaker/default.nix       | 11 +++--
 pkgs/os-specific/linux/drbd-utils/default.nix | 45 ++++++++++---------
 .../linux/ocf-resource-agents/default.nix     | 17 +++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 4 files changed, 52 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/os-specific/linux/ocf-resource-agents/default.nix

diff --git a/pkgs/misc/logging/pacemaker/default.nix b/pkgs/misc/logging/pacemaker/default.nix
index b4b58b39935b..d807ec42fad6 100644
--- a/pkgs/misc/logging/pacemaker/default.nix
+++ b/pkgs/misc/logging/pacemaker/default.nix
@@ -16,7 +16,13 @@
 , pam
 , pkg-config
 , python3
-, resource-agents
+
+# Pacemaker is compiled twice, once with forOCF = true to extract its
+# OCF definitions for use in the ocf-resource-agents derivation, then
+# again with forOCF = false, where the ocf-resource-agents is provided
+# as the OCF_ROOT.
+, forOCF ? false
+, ocf-resource-agents
 } :
 
 stdenv.mkDerivation rec {
@@ -49,7 +55,6 @@ stdenv.mkDerivation rec {
     libxslt.dev
     pam
     python3
-    resource-agents
   ];
 
   configureFlags = [
@@ -60,7 +65,7 @@ stdenv.mkDerivation rec {
     "--enable-systemd"
     "--with-systemdsystemunitdir=/etc/systemd/system"
     "--with-corosync"
-  ];
+  ] ++ lib.optional (!forOCF) "--with-ocfdir=${ocf-resource-agents}/usr/lib/ocf";
 
   installFlags = [ "DESTDIR=${placeholder "out"}" ];
 
diff --git a/pkgs/os-specific/linux/drbd-utils/default.nix b/pkgs/os-specific/linux/drbd-utils/default.nix
index 87925c69f9fc..fda192079368 100644
--- a/pkgs/os-specific/linux/drbd-utils/default.nix
+++ b/pkgs/os-specific/linux/drbd-utils/default.nix
@@ -8,8 +8,14 @@
 , libxslt
 , docbook_xml_dtd_44
 , docbook_xml_dtd_45
-, resource-agents
 , kmod
+
+# drbd-utils are compiled twice, once with forOCF = true to extract
+# its OCF definitions for use in the ocf-resource-agents derivation,
+# then again with forOCF = false, where the ocf-resource-agents is
+# provided as the OCF_ROOT.
+, forOCF ? false
+, ocf-resource-agents
 }:
 
 stdenv.mkDerivation rec {
@@ -25,7 +31,6 @@ stdenv.mkDerivation rec {
     flex
     libxslt
     docbook_xsl
-    resource-agents
   ];
 
   buildInputs = [
@@ -42,10 +47,9 @@ stdenv.mkDerivation rec {
   ];
 
   makeFlags = [
-    "OCF_ROOT=${resource-agents}/lib/ocf"
     "SOURCE_DATE_EPOCH=1"
     "WANT_DRBD_REPRODUCIBLE_BUILD=1"
-  ];
+  ] ++ lib.optional (!forOCF) "OCF_ROOT=${ocf-resource-agents}/usr/lib/ocf}";
 
   installFlags = [
     "prefix="
@@ -64,29 +68,26 @@ stdenv.mkDerivation rec {
   postPatch = ''
     patchShebangs .
     substituteInPlace user/v84/drbdadm_usage_cnt.c \
-      --replace '			"/lib/drbd");' \
-                '			"${placeholder "out"}/lib/drbd");'
+      --replace '"/lib/drbd");' \
+                '"${placeholder "out"}/lib/drbd");'
     substituteInPlace user/v9/drbdsetup_linux.c \
-      --replace '		ret = system("/sbin/modprobe drbd");' \
-                '		ret = system("${kmod}/bin/modprobe drbd");'
+      --replace 'ret = system("/sbin/modprobe drbd");' \
+                'ret = system("${kmod}/bin/modprobe drbd");'
     substituteInPlace user/v84/drbdsetup.c \
       --replace 'system("/sbin/modprobe drbd")' \
                 'system("${kmod}/bin/modprobe drbd")'
     substituteInPlace documentation/ra2refentry.xsl \
       --replace "http://www.oasis-open.org/docbook/xml/4.4/docbookx.dtd" \
                 "${docbook_xml_dtd_44}/xml/dtd/docbook/docbookx.dtd"
-    substituteInPlace documentation/v9/drbd.conf.xml.in \
-      --replace "http://www.oasis-open.org/docbook/xml/4.5/docbookx.dtd" \
-                "${docbook_xml_dtd_45}/xml/dtd/docbook/docbookx.dtd"
-    substituteInPlace documentation/v9/drbdsetup.xml.in \
-      --replace "http://www.oasis-open.org/docbook/xml/4.5/docbookx.dtd" \
-                "${docbook_xml_dtd_45}/xml/dtd/docbook/docbookx.dtd"
-    substituteInPlace documentation/v84/drbdsetup.xml \
-      --replace "http://www.oasis-open.org/docbook/xml/4.5/docbookx.dtd" \
-                "${docbook_xml_dtd_45}/xml/dtd/docbook/docbookx.dtd"
-    substituteInPlace documentation/v84/drbd.conf.xml \
-      --replace "http://www.oasis-open.org/docbook/xml/4.5/docbookx.dtd" \
-                "${docbook_xml_dtd_45}/xml/dtd/docbook/docbookx.dtd"
+    function patch_docbook45() {
+      substituteInPlace $1 \
+        --replace "http://www.oasis-open.org/docbook/xml/4.5/docbookx.dtd" \
+                  "${docbook_xml_dtd_45}/xml/dtd/docbook/docbookx.dtd"
+    }
+    patch_docbook45 documentation/v9/drbd.conf.xml.in
+    patch_docbook45 documentation/v9/drbdsetup.xml.in
+    patch_docbook45 documentation/v84/drbdsetup.xml
+    patch_docbook45 documentation/v84/drbd.conf.xml
     # The ja documentation is disabled because:
     # make[1]: Entering directory '/build/drbd-utils-9.16.0/documentation/ja/v84'
     # /nix/store/wyx2nn2pjcn50lc95c6qgsgm606rn0x2-perl5.32.1-po4a-0.62/bin/po4a-translate -f docbook -M utf-8 -L utf-8 -keep 0 -m ../../v84/drbdsetup.xml -p drbdsetup.xml.po -l drbdsetup.xml
@@ -102,8 +103,8 @@ stdenv.mkDerivation rec {
       --replace '$(MAKE) -C documentation/ja/v84 doc' \
                 ""
     substituteInPlace user/v9/drbdtool_common.c \
-      --replace '	add_component_to_path("/lib/drbd");' \
-                '	add_component_to_path("${placeholder "out"}/lib/drbd");'
+      --replace 'add_component_to_path("/lib/drbd");' \
+                'add_component_to_path("${placeholder "out"}/lib/drbd");'
   '';
 
   preConfigure = ''
diff --git a/pkgs/os-specific/linux/ocf-resource-agents/default.nix b/pkgs/os-specific/linux/ocf-resource-agents/default.nix
new file mode 100644
index 000000000000..94c048f4e375
--- /dev/null
+++ b/pkgs/os-specific/linux/ocf-resource-agents/default.nix
@@ -0,0 +1,17 @@
+# This combines together OCF definitions from other derivations.
+# https://github.com/ClusterLabs/resource-agents/blob/master/doc/dev-guides/ra-dev-guide.asc
+{ stdenv
+, lib
+, runCommand
+, lndir
+, resource-agents
+, drbd-utilsForOCF
+, pacemakerForOCF
+} :
+
+runCommand "ocf-resource-agents" {} ''
+  mkdir -p $out/usr/lib/ocf
+  ${lndir}/bin/lndir -silent "${resource-agents}/lib/ocf/" $out/usr/lib/ocf
+  ${lndir}/bin/lndir -silent "${drbd-utilsForOCF}/usr/lib/ocf/" $out/usr/lib/ocf
+  ${lndir}/bin/lndir -silent "${pacemakerForOCF}/usr/lib/ocf/" $out/usr/lib/ocf
+''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e06ce8788a8a..04896a930997 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16820,6 +16820,7 @@ in
   osinfo-db-tools = callPackage ../tools/misc/osinfo-db-tools { };
 
   pacemaker = callPackage ../misc/logging/pacemaker { };
+  pacemakerForOCF = callPackage ../misc/logging/pacemaker { forOCF = true; };
 
   p11-kit = callPackage ../development/libraries/p11-kit { };
 
@@ -19513,6 +19514,7 @@ in
   dmraid = callPackage ../os-specific/linux/dmraid { lvm2 = lvm2_dmeventd; };
 
   drbd-utils = callPackage ../os-specific/linux/drbd-utils { };
+  drbd-utilsForOCF = callPackage ../os-specific/linux/drbd-utils { forOCF = true; };
 
   dropwatch = callPackage ../os-specific/linux/dropwatch { };
 
@@ -20605,6 +20607,8 @@ in
 
   resource-agents = callPackage ../os-specific/linux/resource-agents { };
 
+  ocf-resource-agents = callPackage ../os-specific/linux/ocf-resource-agents { };
+
   rfkill_udev = callPackage ../os-specific/linux/rfkill/udev.nix { };
 
   riscv-pk = callPackage ../misc/riscv-pk { };
