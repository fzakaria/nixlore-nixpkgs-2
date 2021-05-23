From: "fortuneteller2k" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.rtl8812bu: init at 5.6.1.20210512
Date: Sun, 23 May 2021 09:32:48 +0000
Message-ID: <124117.patch.069fffb3aa67@nixpkgs.nixlore.dev>
In-Reply-To: <124117@nixpkgs.nixlore.dev>
References: <124117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124117/commits/069fffb3aa675c03e11c9632b1427cc7cc137828
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rtl8812bu/default.nix | 52 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/os-specific/linux/rtl8812bu/default.nix

diff --git a/pkgs/os-specific/linux/rtl8812bu/default.nix b/pkgs/os-specific/linux/rtl8812bu/default.nix
new file mode 100644
index 000000000000..8b70faca2b5e
--- /dev/null
+++ b/pkgs/os-specific/linux/rtl8812bu/default.nix
@@ -0,0 +1,52 @@
+{ lib, stdenv, fetchFromGitHub, kernel, bc, nukeReferences }:
+
+stdenv.mkDerivation rec {
+  pname = "rtl8812bu";
+  version = "${kernel.version}-5.6.1.20210512";
+
+  src = fetchFromGitHub {
+    owner = "fastoe";
+    repo = "RTL8812BU";
+    rev = "e6b5900f2593a94f5864091fb091f592655f7de2";
+    sha256 = "sha256-JBeklU/pYkHvMaSBQGNMS/SffP6aHapYnpn513/DdAM=";
+  };
+
+  nativeBuildInputs = [ bc nukeReferences ];
+
+  buildInputs = kernel.moduleBuildDependencies;
+
+  hardeningDisable = [ "pic" ];
+
+  prePatch = ''
+    substituteInPlace ./Makefile \
+      --replace /lib/modules/ "${kernel.dev}/lib/modules/" \
+      --replace '$(shell uname -r)' "${kernel.modDirVersion}" \
+      --replace /sbin/depmod \# \
+      --replace '$(MODDESTDIR)' "$out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/"
+  '';
+
+  makeFlags = [
+    "ARCH=${stdenv.hostPlatform.linuxArch}"
+    "KSRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    ("CONFIG_PLATFORM_I386_PC=" + (if (stdenv.hostPlatform.isi686 || stdenv.hostPlatform.isx86_64) then "y" else "n"))
+    ("CONFIG_PLATFORM_ARM_RPI=" + (if (stdenv.hostPlatform.isAarch32 || stdenv.hostPlatform.isAarch64) then "y" else "n"))
+  ] ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) [
+    "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
+  ];
+
+  preInstall = ''
+    mkdir -p "$out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/"
+  '';
+
+  postInstall = ''
+    nuke-refs $out/lib/modules/*/kernel/net/wireless/*.ko
+  '';
+
+  meta = with lib; {
+    description = "Realtek rtl8812bu driver";
+    homepage = "https://github.com/fastoe/RTL8812BU";
+    license = licenses.gpl2Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ fortuneteller2k ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6cbb4e447884..daab6e6015a6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20572,6 +20572,8 @@ in
 
     rtl8812au = callPackage ../os-specific/linux/rtl8812au { };
 
+    rtl8812bu = callPackage ../os-specific/linux/rtl8812bu { };
+
     rtl8814au = callPackage ../os-specific/linux/rtl8814au { };
 
     rtl88xxau-aircrack = callPackage ../os-specific/linux/rtl88xxau-aircrack { };
