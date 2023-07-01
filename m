From: "Archit Gupta" <archit@accelbread.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] r8152-udev-rules: init at 2.16.3.20221209
Date: Sat, 01 Jul 2023 20:50:11 +0000
Message-ID: <240973.patch.dfa0aa1a464b@nixpkgs.nixlore.dev>
In-Reply-To: <240973@nixpkgs.nixlore.dev>
References: <240973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240973/commits/dfa0aa1a464b6ff9863033e0d042a5958ae7bcc6
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/r8152-udev-rules/default.nix        | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/os-specific/linux/r8152-udev-rules/default.nix

diff --git a/pkgs/os-specific/linux/r8152-udev-rules/default.nix b/pkgs/os-specific/linux/r8152-udev-rules/default.nix
new file mode 100644
index 000000000000..62a39d2aa993
--- /dev/null
+++ b/pkgs/os-specific/linux/r8152-udev-rules/default.nix
@@ -0,0 +1,33 @@
+{ stdenv
+, fetchFromGitHub
+, lib
+}:
+stdenv.mkDerivation rec {
+  pname = "r8152-udev-rules";
+  version = "2.16.3.20221209";
+
+  src = fetchFromGitHub {
+    owner = "wget";
+    repo = "realtek-r8152-linux";
+    rev = "v${version}";
+    sha256 = "sha256-RaYuprQFbWAy8CtSZOau0Qlo3jtZnE1AhHBgzASopSA=";
+  };
+
+  # We don't want to build the kernel module
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/lib/udev/rules.d
+    cp 50-usb-realtek-net.rules $out/lib/udev/rules.d/
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Udev rules for Realtek RTL8152/RTL8153 USB Ethernet adapters.";
+    license = lib.licenses.gpl2Only;
+    homepage = "https://www.realtek.com/en/component/zoo/category/network-interface-controllers-10-100-1000m-gigabit-ethernet-usb-3-0-software";
+    maintainers = with lib.maintainers; [ accelbread ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6ca8b1f03f2..dd2592cbf60d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28884,6 +28884,8 @@ with pkgs;
 
   rtw88-firmware = callPackage ../os-specific/linux/firmware/rtw88-firmware { };
 
+  r8152-udev-rules = callPackage ../os-specific/linux/r8152-udev-rules { };
+
   rvvm = callPackage ../applications/virtualization/rvvm { };
 
   s3ql = callPackage ../tools/backup/s3ql { };
