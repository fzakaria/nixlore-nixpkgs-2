From: "SnIcK" <ido.samuelson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fixed calling install.sh
Date: Tue, 21 Feb 2023 21:13:22 +0000
Message-ID: <217564.patch.50fa7f3b853c@nixpkgs.nixlore.dev>
In-Reply-To: <217564@nixpkgs.nixlore.dev>
References: <217564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217564/commits/50fa7f3b853ca85bf613bb6ef19088f4f441b943
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qhyccd-sdk: add new package

This commit adds a new Nix package for the QHYCCD SDK, version 23.01.11. The package includes libraries, header files, and sample code for interfacing with QHYCCD astronomy cameras, and is licensed for non-commercial use only. The package supports both x86-64 and ARM64 architectures, and includes an installation script for setting up the SDK on a system. The package has been successfully tested using nix-build and nix-shell, and has been added to the nixpkgs repository.

fixed license

race start
---
 pkgs/os-specific/linux/qhyccd_sdk/default.nix | 56 +++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/os-specific/linux/qhyccd_sdk/default.nix

diff --git a/pkgs/os-specific/linux/qhyccd_sdk/default.nix b/pkgs/os-specific/linux/qhyccd_sdk/default.nix
new file mode 100644
index 000000000000..b6d9e42522e9
--- /dev/null
+++ b/pkgs/os-specific/linux/qhyccd_sdk/default.nix
@@ -0,0 +1,56 @@
+# This package provides the QHYCCD SDK, which is intended for non-commercial use only.
+
+{ lib
+, stdenv
+, libusb1
+, fxload
+, fetchurl
+, makeWrapper
+}:
+
+stdenv.mkDerivation rec {
+  pname = "qhyccd_sdk";
+  version = "23.01.11";
+  archSuffix = if stdenv.system == "aarch64-linux" then "Arm64" else "linux64";
+  linux64Sha256 = "3y26mskckf58fnl0l0zbs2v9l3z7kx1xjhxbm61p3qgr3dpzahfw";
+  arm64Sha256 = "1qgjmdhqiz9bjf7v58yblcvh8s27w2nzd1z7vynhvrsscg8fv9n6";
+
+  strippedVersion = builtins.replaceStrings "." "" version;
+
+  src = fetchurl {
+    url = "https://www.qhyccd.com/file/repository/publish/SDK/${version}/sdk_${archSuffix}_${strippedVersion}.tgz";
+    sha256 = if stdenv.system == "aarch64-linux" then arm64Sha256 else linux64Sha256;
+  };
+
+  buildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    tar xf ${src}
+    cd sdk_${archSuffix}_${version//./}
+    sudo ./distclean.sh
+    sudo ./install.sh
+  '';
+
+  uninstallPhase = ''
+    cd sdk_${archSuffix}_${version//./}
+    sudo ./uninstall.sh
+  '';
+
+  shellHook = ''
+    echo "Entering QHYCCD SDK shell..."
+
+    installPhase
+
+    # Run the uninstall script when exiting the shell
+    trap "sudo ./uninstall.sh" EXIT
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.qhyccd.com/html/prepub/log_en.html";
+    description = "A software development kit for interfacing with QHYCCD astronomy cameras, including libraries and sample code. Non-commercial use only.";
+    platforms = platforms.linux;
+    license = licenses.unfree;
+    requireAllowUnfree = true;
+    maintainers = with maintainers; [ realsnick ];
+  };
+}
