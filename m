From: "Takafumi Asano" <cariandrum22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libdaq: init at 3.0.11
Date: Fri, 22 Sep 2023 01:45:02 +0000
Message-ID: <256601.patch.d6ceadd7e9af@nixpkgs.nixlore.dev>
In-Reply-To: <256601@nixpkgs.nixlore.dev>
References: <256601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256601/commits/d6ceadd7e9affc351a2c47087ae581118d25df25
X-GitHub-Login: cariandrum22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libdaq/default.nix | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/libraries/libdaq/default.nix

diff --git a/pkgs/development/libraries/libdaq/default.nix b/pkgs/development/libraries/libdaq/default.nix
new file mode 100644
index 000000000000..5c5bbba0f1f9
--- /dev/null
+++ b/pkgs/development/libraries/libdaq/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, pkg-config
+, cmocka
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libdaq";
+  version = "3.0.11";
+
+  src = fetchFromGitHub {
+    owner = "snort3";
+    repo = "libdaq";
+    rev = "v${version}";
+    sha256 = "sha256-3Pk0zKFztY/m4IFlGQ1t0KwF8kj3j9jZCjglsdtjbXc=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
+
+  configurePhase = ''
+    ./configure --prefix=$out --disable-fst-module
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/snort3/libdaq";
+    license = licenses.gpl2;
+    description = "The Data AcQuisition Library";
+    longDescription = ''
+      LibDAQ is a pluggable abstraction layer for interacting with a data source
+      (traditionally a network interface or network data plane).
+      Applications using LibDAQ use the library API defined in daq.h to load,
+      configure, and interact with pluggable DAQ modules.
+    '';
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ cariandrum22 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3152ba9af698..2234238d4c0b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22786,6 +22786,8 @@ with pkgs;
 
   libdaemon = callPackage ../development/libraries/libdaemon { };
 
+  libdaq = callPackage ../development/libraries/libdaq { };
+
   libdatovka = callPackage ../development/libraries/libdatovka { };
 
   libdatrie = callPackage ../development/libraries/libdatrie { };
