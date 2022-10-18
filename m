From: =?utf-8?q?Simon_K=C3=A4mpe?= <simon.kampe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] igh-ethercat-master: init at 1.5.2 (2022-11-02)
Date: Tue, 18 Oct 2022 08:45:07 +0000
Message-ID: <196556.patch.68f99e2c451f@nixpkgs.nixlore.dev>
In-Reply-To: <196556@nixpkgs.nixlore.dev>
References: <196556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196556/commits/68f99e2c451f72d43c3593103439bd5fcd632655
X-GitHub-Login: simonkampe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/igh-ethercat-master/default.nix     | 74 +++++++++++++++++++
 .../igh-ethercat-master/ethercatctl.in.patch  | 14 ++++
 pkgs/top-level/linux-kernels.nix              |  2 +
 3 files changed, 90 insertions(+)
 create mode 100644 pkgs/os-specific/linux/igh-ethercat-master/default.nix
 create mode 100644 pkgs/os-specific/linux/igh-ethercat-master/ethercatctl.in.patch

diff --git a/pkgs/os-specific/linux/igh-ethercat-master/default.nix b/pkgs/os-specific/linux/igh-ethercat-master/default.nix
new file mode 100644
index 000000000000..d93f883277cd
--- /dev/null
+++ b/pkgs/os-specific/linux/igh-ethercat-master/default.nix
@@ -0,0 +1,74 @@
+{ lib, stdenv, fetchFromGitLab, autoconf, automake, pkg-config, libtool, kmod, iproute2, kernel }:
+
+stdenv.mkDerivation {
+  pname = "igh-ethercat-master";
+  version = "unstable-2022-11-02-${kernel.modDirVersion}";
+
+  src = fetchFromGitLab {
+    owner = "etherlab.org";
+    repo = "ethercat";
+    rev = "2e2cef6131895336f87c57c18fe78ae01a90d3de";
+    sha256 = "sha256-f60MWcbmOGe1Zflig9gxd52HVD8hyJ9AdopCUbsfecg=";
+  };
+
+  nativeBuildInputs = [ autoconf automake pkg-config libtool ] ++ kernel.moduleBuildDependencies;
+
+  makeFlags = [
+    "all"
+    "modules"
+  ];
+
+  patches = [
+    ./ethercatctl.in.patch
+  ];
+
+  postPatch = ''
+    # Patch paths in ethercatctl script template
+    sed -i script/ethercatctl.in \
+      -e 's#LSMOD=/sbin/lsmod#LSMOD=${kmod}/bin/lsmod#' \
+      -e 's#MODPROBE=/sbin/modprobe#LSMOD=${kmod}/bin/modprobe#' \
+      -e 's#RMMOD=/sbin/rmmod#LSMOD=${kmod}/bin/rmmod#' \
+      -e 's#MODINFO=/sbin/modinfo#LSMOD=${kmod}/bin/modinfo#' \
+      -e 's#IP=/bin/ip#LSMOD=${iproute2}/bin/ip#'
+  '';
+
+  preConfigure = ''
+    bash ./bootstrap
+  '';
+
+  configureFlags = [
+    "--with-linux-dir=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build/"
+    "--disable-8139too"
+    "--disable-e100"
+    "--disable-e1000"
+    "--disable-e1000e"
+    "--disable-r8169"
+    "--disable-igb"
+    "--enable-ccat"
+  ];
+
+  postConfigure = ''
+    # Copy configured build directory, to use with erhetcat-rs (https://github.com/ethercat-rs/ethercat)
+    mkdir -p $out/build/
+    cp -r * $out/build/
+  '';
+
+  postInstall = ''
+    mkdir -p $out/etc/udev/rules.d/
+    echo KERNEL=\"EtherCAT[0-9]*\", MODE=\"0664\" > $out/etc/udev/rules.d/99-EtherCAT.rules
+
+    mv $out/etc/ $out/templates/
+
+    mkdir -p $out/lib/modules/${kernel.modDirVersion}/misc/
+    cp devices/ec_generic.ko $out/lib/modules/${kernel.modDirVersion}/misc/
+    cp master/ec_master.ko $out/lib/modules/${kernel.modDirVersion}/misc/
+  '';
+
+  meta = with lib; {
+    description = "IgH EtherCAT Master for Linux";
+    homepage = "https://gitlab.com/etherlab.org/ethercat";
+    license = licenses.lgpl21Only;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.simonkampe ];
+  };
+}
diff --git a/pkgs/os-specific/linux/igh-ethercat-master/ethercatctl.in.patch b/pkgs/os-specific/linux/igh-ethercat-master/ethercatctl.in.patch
new file mode 100644
index 000000000000..6db230f65bd8
--- /dev/null
+++ b/pkgs/os-specific/linux/igh-ethercat-master/ethercatctl.in.patch
@@ -0,0 +1,14 @@
+diff --git a/script/ethercatctl.in b/script/ethercatctl.in
+index 2da6e95b..9eda1dd5 100755
+--- a/script/ethercatctl.in
++++ b/script/ethercatctl.in
+@@ -41,7 +41,7 @@ ETHERCAT=@bindir@/ethercat
+
+ #------------------------------------------------------------------------------
+
+-ETHERCAT_CONFIG=@sysconfdir@/ethercat.conf
++ETHERCAT_CONFIG=/etc/ethercat/ethercat.conf
+
+ if [ ! -r ${ETHERCAT_CONFIG} ]; then
+     echo ${ETHERCAT_CONFIG} not existing;
+
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 2b690422ecd5..251c583311f0 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -324,6 +324,8 @@ in {
 
     e1000e = if lib.versionOlder kernel.version "4.10" then  callPackage ../os-specific/linux/e1000e {} else null;
 
+    igh-ethercat-master = callPackage ../os-specific/linux/igh-ethercat-master { };
+
     intel-speed-select = if lib.versionAtLeast kernel.version "5.3" then callPackage ../os-specific/linux/intel-speed-select { } else null;
 
     ixgbevf = callPackage ../os-specific/linux/ixgbevf {};
