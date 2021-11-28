From: "David Anderson" <dave@natulte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] influxdb2: split CLI and server, add compat buildEnv.
Date: Sun, 28 Nov 2021 09:44:06 +0000
Message-ID: <147679.patch.ec3133d46ec6@nixpkgs.nixlore.dev>
In-Reply-To: <147679@nixpkgs.nixlore.dev>
References: <147679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147679/commits/ec3133d46ec6f70b917cdc3053133e783fa40018
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/influxdb2/cli.nix      | 33 +++++++++++++++++++++++
 pkgs/servers/nosql/influxdb2/combined.nix | 12 +++++++++
 pkgs/servers/nosql/influxdb2/default.nix  | 26 +++---------------
 pkgs/top-level/all-packages.nix           |  8 +++++-
 4 files changed, 56 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/servers/nosql/influxdb2/cli.nix
 create mode 100644 pkgs/servers/nosql/influxdb2/combined.nix

diff --git a/pkgs/servers/nosql/influxdb2/cli.nix b/pkgs/servers/nosql/influxdb2/cli.nix
new file mode 100644
index 000000000000..573835a2dd83
--- /dev/null
+++ b/pkgs/servers/nosql/influxdb2/cli.nix
@@ -0,0 +1,33 @@
+{ buildGoModule
+, buildGoPackage
+, fetchFromGitHub
+, lib
+}:
+
+let
+  version = "2.2.1";
+
+  src = fetchFromGitHub {
+    owner = "influxdata";
+    repo = "influx-cli";
+    rev = "v${version}";
+    sha256 = "sha256-9FUchI93xLpQwtpbr5S3GfVrApHaemwbnRPIfAWmG6Y=";
+  };
+
+in buildGoModule {
+  pname = "influx-cli";
+  version = version;
+  src = src;
+
+  vendorSha256 = "sha256-Boz1G8g0fjjlflxZh4V8sd/v0bE9Oy3DpqywOpKxjd0=";
+  subPackages = [ "cmd/influx" ];
+
+  ldflags = [ "-X main.commit=v${version}" "-X main.version=${version}" ];
+
+  meta = with lib; {
+    description = "CLI for managing resources in InfluxDB v2";
+    license = licenses.mit;
+    homepage = "https://influxdata.com/";
+    maintainers = with maintainers; [ abbradar danderson ];
+  };
+}
diff --git a/pkgs/servers/nosql/influxdb2/combined.nix b/pkgs/servers/nosql/influxdb2/combined.nix
new file mode 100644
index 000000000000..285c94d01580
--- /dev/null
+++ b/pkgs/servers/nosql/influxdb2/combined.nix
@@ -0,0 +1,12 @@
+{
+  buildEnv,
+  influxdb2-server,
+  influxdb2-cli,
+}:
+buildEnv {
+  name = "influxdb2";
+  paths = [
+    influxdb2-server
+    influxdb2-cli
+  ];
+}
diff --git a/pkgs/servers/nosql/influxdb2/default.nix b/pkgs/servers/nosql/influxdb2/default.nix
index d793551b741b..3aee5977850b 100644
--- a/pkgs/servers/nosql/influxdb2/default.nix
+++ b/pkgs/servers/nosql/influxdb2/default.nix
@@ -1,4 +1,4 @@
-{ buildGo117Module
+{ buildGoModule
 , fetchFromGitHub
 , fetchurl
 , go-bindata
@@ -15,7 +15,6 @@ let
   version = "2.1.1";
   ui_version = "2.1.2";
   libflux_version = "0.139.0";
-  cli_version = "2.2.1";
 
   src = fetchFromGitHub {
     owner = "influxdata";
@@ -61,21 +60,7 @@ let
     '';
   };
 
-  cli = buildGo117Module {
-    pname = "influxdb-cli";
-    version = version;
-    src = fetchFromGitHub {
-      owner = "influxdata";
-      repo = "influx-cli";
-      rev = "v${cli_version}";
-      sha256 = "sha256-9FUchI93xLpQwtpbr5S3GfVrApHaemwbnRPIfAWmG6Y=";
-    };
-
-    vendorSha256 = "sha256-Boz1G8g0fjjlflxZh4V8sd/v0bE9Oy3DpqywOpKxjd0=";
-    subPackages = [ "cmd/influx" ];
-    ldflags = [ "-X main.commit=v${cli_version}" "-X main.version=${cli_version}" ];
-  };
-in buildGo117Module {
+in buildGoModule {
   pname = "influxdb";
   version = version;
   src = src;
@@ -83,7 +68,7 @@ in buildGo117Module {
   nativeBuildInputs = [ go-bindata pkg-config ];
 
   vendorSha256 = "sha256-GVLAzVJzSsC10ZWDZPP8upydwZG21E+zQ6sMKm1lCY0=";
-  subPackages = [ "cmd/influxd" ];
+  subPackages = [ "cmd/influxd" "cmd/telemetryd" ];
 
   PKG_CONFIG_PATH = "${flux}/pkgconfig";
   # Check that libflux and the UI are at the right version, and embed
@@ -109,9 +94,6 @@ in buildGo117Module {
     go generate
     popd
   '';
-  postInstall = ''
-    ln -s ${cli}/bin/influx $out/bin/influx
-  '';
 
   tags = [ "assets" ];
 
@@ -121,6 +103,6 @@ in buildGo117Module {
     description = "An open-source distributed time series database";
     license = licenses.mit;
     homepage = "https://influxdata.com/";
-    maintainers = with maintainers; [ danderson ];
+    maintainers = with maintainers; [ abbradar danderson ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bc7a2920d766..29efde706804 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21332,7 +21332,13 @@ with pkgs;
   };
 
   influxdb = callPackage ../servers/nosql/influxdb { };
-  influxdb2 = callPackage ../servers/nosql/influxdb2 { };
+  influxdb2-server = callPackage ../servers/nosql/influxdb2 {
+    buildGoModule = buildGo117Module;
+  };
+  influxdb2-cli = callPackage ../servers/nosql/influxdb2/cli.nix {
+    buildGoModule = buildGo117Module;
+  };
+  influxdb2 = callPackage ../servers/nosql/influxdb2/combined.nix { };
 
   mysql57 = callPackage ../servers/sql/mysql/5.7.x.nix {
     inherit (darwin) cctools developer_cmds;
