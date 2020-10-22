From: "Ivan Tham" <pickfire@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtl8822ce: init at v5.9.0.3b
Date: Thu, 22 Oct 2020 02:48:16 +0000
Message-ID: <101317.patch.22f7012f434b@nixpkgs.nixlore.dev>
In-Reply-To: <101317@nixpkgs.nixlore.dev>
References: <101317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101317/commits/22f7012f434ba9670ed11bb5bdf62558a0d00271
X-GitHub-Login: pickfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already available on newer kernels like zen.
---
 maintainers/maintainer-list.nix              |  6 +++
 pkgs/os-specific/linux/rtl8822ce/default.nix | 39 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 3 files changed, 47 insertions(+)
 create mode 100644 pkgs/os-specific/linux/rtl8822ce/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index eeb23378b6a2..ff9c03b58b70 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6711,6 +6711,12 @@
     githubId = 627831;
     name = "Hoang Xuan Phu";
   };
+  pickfire = {
+    email = "pickfire@riseup.net";
+    github = "pickfire";
+    githubId = 4687791;
+    name = "Ivan Tham";
+  };
   pierrechevalier83 = {
     email = "pierrechevalier83@gmail.com";
     github = "pierrechevalier83";
diff --git a/pkgs/os-specific/linux/rtl8822ce/default.nix b/pkgs/os-specific/linux/rtl8822ce/default.nix
new file mode 100644
index 000000000000..005ee68e3b53
--- /dev/null
+++ b/pkgs/os-specific/linux/rtl8822ce/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchFromGitHub, kernel, bc }:
+
+stdenv.mkDerivation rec {
+  # this is already available on newer kernels such as zen
+  name = "rtl8822ce";
+  version = "v5.9.0.3b";
+
+  src = fetchFromGitHub {
+    owner = "rtlwifi-linux";
+    repo = "rtk_wifi_driver_rtl8822ce";
+    rev = version;
+    sha256 = "0cplb37r9dzmzcs9h283478z4szqs7w9ypd8r8pdzhzaa5057fqx";
+  };
+
+  hardeningDisable = [ "pic" ];
+
+  nativeBuildInputs = [ bc ];
+  buildInputs = kernel.moduleBuildDependencies;
+
+  prePatch = ''
+    substituteInPlace ./Makefile \
+      --replace /lib/modules/ "${kernel.dev}/lib/modules/" \
+      --replace '$(shell uname -r)' "${kernel.modDirVersion}" \
+      --replace /sbin/depmod \# \
+      --replace '$(MODDESTDIR)' "$out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/"
+  '';
+
+  preInstall = ''
+    mkdir -p "$out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Realtek rtl8822ce driver";
+    homepage = "https://github.com/rtlwifi-linux/rtk_wifi_driver_rtl8822ce";
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ pickfire ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b07bd0db037..54d96c400e87 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18000,6 +18000,8 @@ in
 
     rtl8821cu = callPackage ../os-specific/linux/rtl8821cu { };
 
+    rtl8822ce = callPackage ../os-specific/linux/rtl8822ce { };
+
     rtlwifi_new = callPackage ../os-specific/linux/rtlwifi_new { };
 
     openafs = callPackage ../servers/openafs/1.6/module.nix { };
