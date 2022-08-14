From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtl8188fu: init at 2022-06-11
Date: Sun, 14 Aug 2022 23:25:05 +0000
Message-ID: <186733.patch.71b0a4b2d720@nixpkgs.nixlore.dev>
In-Reply-To: <186733@nixpkgs.nixlore.dev>
References: <186733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186733/commits/71b0a4b2d7205a0f88bffa5244636ec9c4ccdc2c
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rtl8188fu/default.nix | 38 ++++++++++++++++++++
 pkgs/top-level/linux-kernels.nix             |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/os-specific/linux/rtl8188fu/default.nix

diff --git a/pkgs/os-specific/linux/rtl8188fu/default.nix b/pkgs/os-specific/linux/rtl8188fu/default.nix
new file mode 100644
index 000000000000..f2ef20e3ae4a
--- /dev/null
+++ b/pkgs/os-specific/linux/rtl8188fu/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, lib, fetchFromGitHub, kernel }:
+
+stdenv.mkDerivation rec {
+  name = "rtl8188fu-${kernel.version}-${version}";
+  version = "2022-06-11";
+
+  src = fetchFromGitHub ({
+    owner = "kelebek333";
+    repo = "rtl8188fu";
+  } // (if stdenv.targetPlatform.isAarch32 || stdenv.targetPlatform.isAarch64 then {
+    rev = "31448865d3a262971e571e3ee1d4d78b4438dfa8";
+    sha256 = "sha256-5k0iDGj+K2ctI2G3SmGzjDk+E8ZpONP2A3G1ScvNx9s=";
+  } else {
+    rev = "dfe0a5090a1ec593ba558b589f092cce29e6256f";
+    sha256 = "sha256-ZUoNXD1ATEHTrHwW7EBLk7I7gASGv9U/GAYSjBvrQoU=";
+  }));
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  makeFlags = kernel.makeFlags ++ [
+    "KSRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+  ];
+
+  installPhase = ''
+    install -D rtl8188fu.ko -t $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/wireless
+    install -D firmware/rtl8188fufw.bin -t $out/lib/firmware/rtlwifi
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Driver for Realtek rtl8188fu";
+    homepage = "https://github.com/kelebek333/rtl8188fu";
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ puffnfresh ];
+  };
+}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index bb19710ffd87..ece303f2bad0 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -377,6 +377,8 @@ in {
 
     rtl8188eus-aircrack = callPackage ../os-specific/linux/rtl8188eus-aircrack { };
 
+    rtl8188fu = callPackage ../os-specific/linux/rtl8188fu { };
+
     rtl8192eu = callPackage ../os-specific/linux/rtl8192eu { };
 
     rtl8189es = callPackage ../os-specific/linux/rtl8189es { };
