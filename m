From: "Okina Matara" <okinan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.vendor-reset: init at 0.0.18
Date: Sat, 28 Nov 2020 19:47:59 +0000
Message-ID: <105280.patch.a192892a5786@nixpkgs.nixlore.dev>
In-Reply-To: <105280@nixpkgs.nixlore.dev>
References: <105280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105280/commits/a192892a5786d27e33808eb4958adcaef0d34b8a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/vendor-reset/default.nix            | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/os-specific/linux/vendor-reset/default.nix

diff --git a/pkgs/os-specific/linux/vendor-reset/default.nix b/pkgs/os-specific/linux/vendor-reset/default.nix
new file mode 100644
index 000000000000..ba36178953e0
--- /dev/null
+++ b/pkgs/os-specific/linux/vendor-reset/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchFromGitHub, kernel }:
+
+assert stdenv.lib.versionAtLeast kernel.version "5.0";
+
+stdenv.mkDerivation rec {
+  pname = "vendor-reset";
+  version = "0.0.18";
+
+  src = fetchFromGitHub {
+    owner = "gnif";
+    repo = pname;
+    rev = "a6458b3dbf62b00844e52fb4f2e0b679eaf1e625";
+    sha256 = "0lq8j2qpvym5jhkab78kyc7flg3wfzpwnjc7kjdsgbzg2g2nm8d2";
+  };
+
+  makeFlags = [
+    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/gnif/vendor-reset";
+    description = "Kernel module that is capable of resetting hardware devices";
+    maintainers = with maintainers; [ chiiruno ];
+    license = licenses.gpl2Plus;
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 94e18adbc2a5..c0f9b7e58e3f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18440,6 +18440,8 @@ in
 
     v86d = callPackage ../os-specific/linux/v86d { };
 
+    vendor-reset = callPackage ../os-specific/linux/vendor-reset { };
+
     vhba = callPackage ../misc/emulators/cdemu/vhba.nix { };
 
     virtualbox = callPackage ../os-specific/linux/virtualbox {
