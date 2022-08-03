From: "oluceps" <i@oluceps.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensk-udev-rules: init at ctap2.0
Date: Wed, 03 Aug 2022 08:21:07 +0000
Message-ID: <184966.patch.6509c18c73b6@nixpkgs.nixlore.dev>
In-Reply-To: <184966@nixpkgs.nixlore.dev>
References: <184966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184966/commits/6509c18c73b65e3d953822705551e4ae39851790
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: ocfox <i@ocfox.me>
---
 .../linux/opensk-udev-rules/55-opensk.rules   |  1 +
 .../linux/opensk-udev-rules/default.nix       | 24 +++++++++++++++++++
 .../linux/opensk-udev-rules/update.sh         |  2 ++
 pkgs/top-level/all-packages.nix               |  2 ++
 4 files changed, 29 insertions(+)
 create mode 100644 pkgs/os-specific/linux/opensk-udev-rules/55-opensk.rules
 create mode 100644 pkgs/os-specific/linux/opensk-udev-rules/default.nix
 create mode 100755 pkgs/os-specific/linux/opensk-udev-rules/update.sh

diff --git a/pkgs/os-specific/linux/opensk-udev-rules/55-opensk.rules b/pkgs/os-specific/linux/opensk-udev-rules/55-opensk.rules
new file mode 100644
index 000000000000..b1c8c6002c32
--- /dev/null
+++ b/pkgs/os-specific/linux/opensk-udev-rules/55-opensk.rules
@@ -0,0 +1 @@
+SUBSYSTEM=="hidraw", SUBSYSTEMS=="usb", ATTRS{idVendor}=="1915", ATTRS{idProduct}=="521f", ATTRS{product}=="OpenSK", MODE="0660", GROUP="logindev", TAG+="uaccess"
diff --git a/pkgs/os-specific/linux/opensk-udev-rules/default.nix b/pkgs/os-specific/linux/opensk-udev-rules/default.nix
new file mode 100644
index 000000000000..8875b6cc8f11
--- /dev/null
+++ b/pkgs/os-specific/linux/opensk-udev-rules/default.nix
@@ -0,0 +1,24 @@
+{ lib
+, stdenv
+}:
+## Usage
+# In NixOS, simply add this package to services.udev.packages:
+#   services.udev.packages = [ pkgs.opensk-udev-rules ];
+stdenv.mkDerivation rec {
+  pname = "opensk-udev-rules";
+  version = "ctap2.0";
+  udevRules = ./55-opensk.rules;
+  dontUnpack = true;
+
+  installPhase = ''
+    install -Dm 644 "${udevRules}" $out/lib/udev/rules.d/55-opensk.rules
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/google/OpenSK";
+    description = "Official OpenSK udev rules list";
+    platforms = platforms.linux;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ oluceps ];
+  };
+}
diff --git a/pkgs/os-specific/linux/opensk-udev-rules/update.sh b/pkgs/os-specific/linux/opensk-udev-rules/update.sh
new file mode 100755
index 000000000000..1bc5feb0cce9
--- /dev/null
+++ b/pkgs/os-specific/linux/opensk-udev-rules/update.sh
@@ -0,0 +1,2 @@
+#!/bin/sh
+wget -O 55-opensk.rules "https://raw.githubusercontent.com/google/OpenSK/stable/rules.d/55-opensk.rules"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a077ad5cced..2993f82875cf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25653,6 +25653,8 @@ with pkgs;
 
   open-sans = callPackage ../data/fonts/open-sans { };
 
+  opensk-udev-rules = callPackage ../os-specific/linux/opensk-udev-rules { };
+
   openmoji-color = callPackage ../data/fonts/openmoji { variant = "color"; };
 
   openmoji-black = callPackage ../data/fonts/openmoji { variant = "black"; };
