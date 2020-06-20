From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pc-ble-driver: init at 4.1.1
Date: Sat, 20 Jun 2020 14:59:51 +0000
Message-ID: <91173.patch.719c89d2e63c@nixpkgs.nixlore.dev>
In-Reply-To: <91173@nixpkgs.nixlore.dev>
References: <91173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91173/commits/719c89d2e63cf7e25e98068f2070e267e0cdbcfc
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a requirement for the already-existing pc-ble-driver-py python module.

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
---
 .../tools/misc/pc-ble-driver/default.nix      | 51 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/tools/misc/pc-ble-driver/default.nix

diff --git a/pkgs/development/tools/misc/pc-ble-driver/default.nix b/pkgs/development/tools/misc/pc-ble-driver/default.nix
new file mode 100644
index 000000000000..26b040dbab70
--- /dev/null
+++ b/pkgs/development/tools/misc/pc-ble-driver/default.nix
@@ -0,0 +1,51 @@
+{ stdenv
+, fetchFromGitHub
+# buildInputs
+, cmake
+, git
+, pkgconfig
+# propagatedBuildInputs
+, asio
+, catch2
+, IOKit
+, udev
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pc-ble-driver";
+  version = "4.1.1";
+
+  src = fetchFromGitHub {
+    owner = "NordicSemiconductor";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1llhkpbdbsq9d91m873vc96bprkgpb5wsm5fgs1qhzdikdhg077q";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    git
+    pkgconfig
+  ];
+
+  propagatedBuildInputs = [
+    asio
+    catch2
+  ] ++ stdenv.lib.optionals stdenv.isDarwin [
+    IOKit
+  ] ++ stdenv.lib.optionals stdenv.isLinux [
+    udev
+  ];
+
+  cmakeFlags = [
+    "-DNRF_BLE_DRIVER_VERSION=${version}"
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Desktop library for Bluetooth low energy development";
+    homepage = "https://github.com/NordicSemiconductor/pc-ble-driver";
+    platforms = platforms.unix;
+    license = licenses.unfreeRedistributable;
+    maintainers = [ stdenv.lib.maintainers.siriobalmelli ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index de6cd4fb7556..a5488361f803 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10895,6 +10895,10 @@ in
 
   nrfutil = callPackage ../development/tools/misc/nrfutil { };
 
+  pc-ble-driver = callPackage ../development/tools/misc/pc-ble-driver {
+    inherit (darwin.apple_sdk.frameworks) IOKit;
+  };
+
   obelisk = callPackage ../development/tools/ocaml/obelisk { };
 
   obuild = callPackage ../development/tools/ocaml/obuild { };
