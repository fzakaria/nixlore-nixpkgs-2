From: =?utf-8?q?Samuel_Gr=C3=A4fenstein?= <git@samuelgrf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages_latest.hid-playstation: init at unstable-2021-02-25
Date: Tue, 16 Feb 2021 16:31:39 +0000
Message-ID: <113321.patch.ef0dca9753fb@nixpkgs.nixlore.dev>
In-Reply-To: <113321@nixpkgs.nixlore.dev>
References: <113321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113321/commits/ef0dca9753fb8633c82bd8c6a0b305f441573d1c
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/hid-playstation/default.nix         | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/os-specific/linux/hid-playstation/default.nix

diff --git a/pkgs/os-specific/linux/hid-playstation/default.nix b/pkgs/os-specific/linux/hid-playstation/default.nix
new file mode 100644
index 000000000000..7ba9e1867d16
--- /dev/null
+++ b/pkgs/os-specific/linux/hid-playstation/default.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, fetchgit, kernel }:
+
+stdenv.mkDerivation rec {
+  pname = "hid-playstation-${kernel.version}";
+  version = "unstable-2021-02-25";
+
+  src = fetchgit {
+    url = "https://aur.archlinux.org/hid-playstation-dkms.git";
+    rev = "91d7194235d5d1116c038edf40fc2720f14353ec";
+    sha256 = "sha256-Uv1Wd8Fkho2EYSkwFhqQ0c6zE6W/sjHqOHnS2caOc4A=";
+  };
+
+  patches = [ "${src}/disable-ff-enabled-check.patch" ];
+
+  makeFlags = [
+    "KERNEL_SRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "DESTDIR=\${out}/lib/modules/${kernel.modDirVersion}/kernel/drivers/hid"
+  ];
+
+  preInstall = ''
+    mkdir -p "$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/hid"
+  '';
+
+  meta = with lib; {
+    description = "Sony's official HID driver for the PS5 DualSense controller";
+    homepage = "https://patchwork.kernel.org/project/linux-input/list/?series=429573";
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ samuelgrf ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d70c6f9bda07..56808bdb389f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19258,6 +19258,8 @@ in
 
     gcadapter-oc-kmod = callPackage ../os-specific/linux/gcadapter-oc-kmod { };
 
+    hid-playstation = if lib.versionAtLeast kernel.version "5.10" then callPackage ../os-specific/linux/hid-playstation { } else null;
+
     hyperv-daemons = callPackage ../os-specific/linux/hyperv-daemons { };
 
     e1000e = if lib.versionOlder kernel.version "4.10" then  callPackage ../os-specific/linux/e1000e {} else null;
