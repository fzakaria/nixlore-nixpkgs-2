From: "Pooya Moradi" <pvonmoradi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/25] ecpdap: move the directory to pkgs/development/embedded/fpga/
Date: Thu, 12 Aug 2021 19:02:27 +0000
Message-ID: <133653.patch.864adb1a08cf@nixpkgs.nixlore.dev>
In-Reply-To: <133653@nixpkgs.nixlore.dev>
References: <133653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133653/commits/864adb1a08cf2303569e4c8f9aa4fc306782704b
X-GitHub-Login: pvonmoradi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../embedded/fpga/ecpdap/default.nix          | 37 +++++++++++++++++++
 pkgs/development/tools/ecpdap/default.nix     | 37 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 38 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/development/embedded/fpga/ecpdap/default.nix
 delete mode 100644 pkgs/development/tools/ecpdap/default.nix

diff --git a/pkgs/development/embedded/fpga/ecpdap/default.nix b/pkgs/development/embedded/fpga/ecpdap/default.nix
new file mode 100644
index 000000000000..38ba9d78712e
--- /dev/null
+++ b/pkgs/development/embedded/fpga/ecpdap/default.nix
@@ -0,0 +1,37 @@
+{ lib, stdenv, fetchFromGitHub, rustPlatform, pkg-config, libusb1, AppKit }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "ecpdap";
+  version = "0.1.7";
+
+  src = fetchFromGitHub {
+    owner = "adamgreig";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-fdvpGmEy54i48H6YJ4E1LIuogimNEL8PJS5ScoW/6DM=";
+  };
+
+  cargoSha256 = "sha256-2YARNoHVDBwGr8FE/oRlNZMX/vCPIre7OnZbr04eF/M=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ libusb1 ]
+    ++ lib.optional stdenv.isDarwin AppKit;
+
+  postInstall = ''
+    mkdir -p $out/etc/udev/rules.d
+    cp drivers/*.rules $out/etc/udev/rules.d
+  '';
+
+  meta = with lib; {
+    description = "A tool to program ECP5 FPGAs";
+    longDescription = ''
+      ECPDAP allows you to program ECP5 FPGAs and attached SPI flash
+      using CMSIS-DAP probes in JTAG mode.
+    '';
+    homepage = "https://github.com/adamgreig/ecpdap";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ expipiplus1 ];
+  };
+}
+
diff --git a/pkgs/development/tools/ecpdap/default.nix b/pkgs/development/tools/ecpdap/default.nix
deleted file mode 100644
index 38ba9d78712e..000000000000
--- a/pkgs/development/tools/ecpdap/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, rustPlatform, pkg-config, libusb1, AppKit }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "ecpdap";
-  version = "0.1.7";
-
-  src = fetchFromGitHub {
-    owner = "adamgreig";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-fdvpGmEy54i48H6YJ4E1LIuogimNEL8PJS5ScoW/6DM=";
-  };
-
-  cargoSha256 = "sha256-2YARNoHVDBwGr8FE/oRlNZMX/vCPIre7OnZbr04eF/M=";
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [ libusb1 ]
-    ++ lib.optional stdenv.isDarwin AppKit;
-
-  postInstall = ''
-    mkdir -p $out/etc/udev/rules.d
-    cp drivers/*.rules $out/etc/udev/rules.d
-  '';
-
-  meta = with lib; {
-    description = "A tool to program ECP5 FPGAs";
-    longDescription = ''
-      ECPDAP allows you to program ECP5 FPGAs and attached SPI flash
-      using CMSIS-DAP probes in JTAG mode.
-    '';
-    homepage = "https://github.com/adamgreig/ecpdap";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ expipiplus1 ];
-  };
-}
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 498d8db67211..860c3c16579c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24011,7 +24011,7 @@ with pkgs;
     jdk = jdk11;
   });
 
-  ecpdap = callPackage ../development/tools/ecpdap {
+  ecpdap = callPackage ../development/embedded/fpga/ecpdap {
     inherit (darwin.apple_sdk.frameworks) AppKit;
   };
 
