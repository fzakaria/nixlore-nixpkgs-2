From: "April John" <waterdev@galaxycrow.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.keymash: init at 0.1.1
Date: Thu, 10 Aug 2023 01:30:40 +0000
Message-ID: <248249.patch.974ed0fb5cc2@nixpkgs.nixlore.dev>
In-Reply-To: <248249@nixpkgs.nixlore.dev>
References: <248249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248249/commits/974ed0fb5cc293e282dafd8ba6230e7c466f420c
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/keymash/default.nix | 37 ++++++++++++++++++++++
 pkgs/top-level/linux-kernels.nix           |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/os-specific/linux/keymash/default.nix

diff --git a/pkgs/os-specific/linux/keymash/default.nix b/pkgs/os-specific/linux/keymash/default.nix
new file mode 100644
index 000000000000..a9d9c3975ced
--- /dev/null
+++ b/pkgs/os-specific/linux/keymash/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, lib, fetchFromGitea, kernel, kmod }:
+let
+  version = "0.1.1";
+in
+stdenv.mkDerivation {
+  pname = "keymash";
+  version = "${version}-${kernel.version}";
+
+  src = fetchFromGitea {
+    domain = "git.bsd.gay";
+    owner = "fef";
+    repo = "keymash";
+    rev = "v${version}";
+    hash = "sha256-sET3NKH8sS9tIvf68nLiNBVQ1so9bISim0Nxr4kd/0I=";
+  };
+
+  hardeningDisable = [ "pic" "format" ];
+  nativeBuildInputs = [ kmod ] ++ kernel.moduleBuildDependencies;
+
+  makeFlags = kernel.makeFlags ++ [
+    "KERNELRELEASE=${kernel.modDirVersion}"
+    "KERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "INSTALL_MOD_PATH=$(out)"
+  ];
+
+  meta = with lib; {
+    longDescription = ''
+      The gay keymash device driver!
+      /dev/keymash provides an endless supply of lowercase characters from the QWERTY home row in a cryptographically secure random order.
+    '';
+    homepage = "https://git.bsd.gay/fef/keymash";
+    license = licenses.gpl2;
+    maintainers = [ maintainers.aprl ];
+    platforms = platforms.linux;
+    broken = lib.versionOlder kernel.version "5.10";
+  };
+}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index c813e7d6e0fb..7a8610383336 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -368,6 +368,8 @@ in {
 
     ena = callPackage ../os-specific/linux/ena {};
 
+    keymash = callPackage ../os-specific/linux/keymash {};
+
     kvdo = callPackage ../os-specific/linux/kvdo {};
 
     lenovo-legion-module = callPackage ../os-specific/linux/lenovo-legion { };
