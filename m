From: "tilcreator" <tilcreator@tc-j.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] paho-mqtt-c: init at 1.3.10
Date: Fri, 01 Apr 2022 19:37:51 +0000
Message-ID: <166862.patch.d03d4d719485@nixpkgs.nixlore.dev>
In-Reply-To: <166862@nixpkgs.nixlore.dev>
References: <166862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166862/commits/d03d4d719485b4bebcde25d3c4ca5d746f886440
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../paho-mqtt-c/change_install_paths.patch    | 13 +++++++
 .../libraries/paho-mqtt-c/default.nix         | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/libraries/paho-mqtt-c/change_install_paths.patch
 create mode 100644 pkgs/development/libraries/paho-mqtt-c/default.nix

diff --git a/pkgs/development/libraries/paho-mqtt-c/change_install_paths.patch b/pkgs/development/libraries/paho-mqtt-c/change_install_paths.patch
new file mode 100644
index 000000000000..3a341e57de38
--- /dev/null
+++ b/pkgs/development/libraries/paho-mqtt-c/change_install_paths.patch
@@ -0,0 +1,13 @@
+diff --git a/Makefile b/Makefile
+index 2c0fc2b..6314b36 100644
+--- a/Makefile
++++ b/Makefile
+@@ -67,7 +67,7 @@ ifndef docdir_work
+ endif
+ 
+ ifndef prefix
+-	prefix = /usr/local
++	prefix =
+ endif
+ 
+ ifndef exec_prefix
diff --git a/pkgs/development/libraries/paho-mqtt-c/default.nix b/pkgs/development/libraries/paho-mqtt-c/default.nix
new file mode 100644
index 000000000000..83d4b7c0d04d
--- /dev/null
+++ b/pkgs/development/libraries/paho-mqtt-c/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, openssl
+}:
+
+stdenv.mkDerivation rec {
+  pname = "paho.mqtt.c";
+  version = "1.3.10";
+
+  src = fetchFromGitHub {
+    owner = "eclipse";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0w0q74yzrj79br3c4pgbw7p0ixbrfb7w2rz1ch4w81gvmb66xd77";
+  };
+
+  buildInputs = [ openssl ];
+
+  patches = [
+    ./change_install_paths.patch
+  ];
+
+  preInstall = ''
+    export DESTDIR=$out
+    export LDCONFIG=echo
+
+    mkdir -p $out/lib $out/bin
+  '';
+
+  meta = with lib; {
+    description = "An Eclipse Paho C client library for MQTT for Windows, Linux and MacOS. API documentation: https://eclipse.github.io/paho.mqtt.c/";
+    homepage = "https://github.com/eclipse/paho.mqtt.c";
+    license = licenses.epl20;
+    maintainers = with maintainers; [ tilcreator ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7f80ef6f80a0..a1845bbbb2a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15633,6 +15633,8 @@ with pkgs;
 
   pahole = callPackage ../development/tools/misc/pahole {};
 
+  paho-mqtt-c = callPackage ../development/libraries/paho-mqtt-c {};
+
   panopticon = callPackage ../development/tools/analysis/panopticon {};
 
   parinfer-rust = callPackage ../development/tools/parinfer-rust {};
