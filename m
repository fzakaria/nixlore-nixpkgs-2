From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] logiops: init at 0.2.3
Date: Wed, 12 Jan 2022 22:28:05 +0000
Message-ID: <154813.patch.b87232b823e5@nixpkgs.nixlore.dev>
In-Reply-To: <154813@nixpkgs.nixlore.dev>
References: <154813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154813/commits/b87232b823e579215fece36246c1698717ab0095
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/logiops/default.nix | 59 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/tools/system/logiops/default.nix

diff --git a/pkgs/tools/system/logiops/default.nix b/pkgs/tools/system/logiops/default.nix
new file mode 100644
index 000000000000..acbc1a8c2889
--- /dev/null
+++ b/pkgs/tools/system/logiops/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, fetchpatch
+, libconfig
+, libevdev
+, pkg-config
+, systemd
+
+# runtime dependency
+, util-linux
+}:
+
+stdenv.mkDerivation rec {
+  pname = "logiops";
+  version = "0.2.3";
+
+  src = fetchFromGitHub {
+    owner = "PixlOne";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1wgv6m1kkxl0hppy8vmcj1237mr26ckfkaqznj1n6cy82vrgdznn";
+  };
+
+  patches = [
+    # Allow for systemd service to be installed at a specified path
+    (fetchpatch {
+      url = "https://github.com/PixlOne/logiops/pull/290/commits/926dfbbcfbfb153e87e0b93cdd90a0c33f1b9ff0.patch";
+      sha256 = "sha256-F1wzK/ha3f3Ssj2HTZbH1s3uB1LeTasBt1Dghk250GY=";
+    })
+  ];
+
+  cmakeFlags = [
+    "-DSYSTEMD_SERVICES_INSTALL_DIR=${placeholder "out"}/share/systemd/system"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    libconfig
+    libevdev
+    systemd # libudev
+  ];
+
+  postFixup = ''
+    sed -i -e 's|/bin/kill|${util-linux}/bin/kill|g' $out/share/systemd/system/*.service
+  '';
+
+  meta = with lib; {
+    description = "An unofficial userspace driver for HID++ Logitech devices";
+    homepage = "https://github.com/PixlOne/logiops";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ jonringer ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index de8a3228ea57..6585bd6d6409 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23604,6 +23604,8 @@ with pkgs;
 
   lmodern = callPackage ../data/fonts/lmodern { };
 
+  logiops = callPackage ../tools/system/logiops { };
+
   logitech-udev-rules = callPackage ../os-specific/linux/logitech-udev-rules {};
 
   # lohit-fonts.assamese lohit-fonts.bengali lohit-fonts.devanagari lohit-fonts.gujarati lohit-fonts.gurmukhi
