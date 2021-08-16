From: "Angus Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] openstackclient: init at 5.5.0
Date: Mon, 16 Aug 2021 02:19:53 +0000
Message-ID: <134282.patch.395c8b01f999@nixpkgs.nixlore.dev>
In-Reply-To: <134282@nixpkgs.nixlore.dev>
References: <134282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134282/commits/395c8b01f99914f12b1f44057cc31be365925cae
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/openstackclient/base.nix    | 52 ++++++++++++++++++++
 pkgs/tools/admin/openstackclient/default.nix |  5 ++
 pkgs/tools/admin/openstackclient/full.nix    |  5 ++
 pkgs/top-level/all-packages.nix              |  4 ++
 4 files changed, 66 insertions(+)
 create mode 100644 pkgs/tools/admin/openstackclient/base.nix
 create mode 100644 pkgs/tools/admin/openstackclient/default.nix
 create mode 100644 pkgs/tools/admin/openstackclient/full.nix

diff --git a/pkgs/tools/admin/openstackclient/base.nix b/pkgs/tools/admin/openstackclient/base.nix
new file mode 100644
index 000000000000..13c2a5d4398a
--- /dev/null
+++ b/pkgs/tools/admin/openstackclient/base.nix
@@ -0,0 +1,52 @@
+{ lib, python3Packages }:
+
+let
+  openstackclient = optionalPlugins: python3Packages.buildPythonApplication rec {
+    pname = "openstackclient";
+    version = "5.5.0";
+
+    src = python3Packages.fetchPypi {
+      inherit version;
+      pname = "python-${pname}";
+      sha256 = "1058v5zqbgly5b6dn3ijcjjvbjxi60iaqhhnrrsr6bqpfh9ljh4d";
+    };
+
+    propagatedBuildInputs = with python3Packages; [
+      pbr
+      cliff
+      iso8601
+      openstacksdk
+      osc-lib
+      oslo-i18n
+      oslo-utils
+      stevedore
+    ] ++ lib.unique ([
+      # Required client plugins
+      python-keystoneclient
+      python-novaclient
+      python-cinderclient
+    ] ++ optionalPlugins);
+
+    checkInputs = with python3Packages; [ stestr requests-mock ddt ];
+    checkPhase = ''
+      stestr run
+    '';
+    pythonImportsCheck = [ "openstackclient" ];
+
+    meta = with lib; {
+      description = "A command-line client for OpenStack";
+      longDescription = "OpenStackClient (aka OSC) is a command-line client for OpenStack that brings the command set for Compute, Identity, Image, Network, Object Store and Block Storage APIs together in a single shell with a uniform command structure";
+      homepage = "https://docs.openstack.org/python-openstackclient/latest/";
+      license = licenses.asl20;
+      maintainers = with maintainers; [ angustrau ];
+    };
+  };
+  base = plugins: (openstackclient plugins) // { inherit withPlugins; };
+
+  # Optional client plugins
+  availablePlugins = with python3Packages; {
+    inherit python-cinderclient python-keystoneclient python-novaclient;
+  };
+  withPlugins = f: base (f availablePlugins);
+in
+  { inherit withPlugins; }
diff --git a/pkgs/tools/admin/openstackclient/default.nix b/pkgs/tools/admin/openstackclient/default.nix
new file mode 100644
index 000000000000..6a20c10746b3
--- /dev/null
+++ b/pkgs/tools/admin/openstackclient/default.nix
@@ -0,0 +1,5 @@
+{ callPackage, lib }:
+let
+  inherit (callPackage ./base.nix { }) withPlugins;
+in
+  withPlugins (lib.const [])
diff --git a/pkgs/tools/admin/openstackclient/full.nix b/pkgs/tools/admin/openstackclient/full.nix
new file mode 100644
index 000000000000..7c388e616cd0
--- /dev/null
+++ b/pkgs/tools/admin/openstackclient/full.nix
@@ -0,0 +1,5 @@
+{ callPackage }:
+let
+  inherit (callPackage ./base.nix { }) withPlugins;
+in
+  withPlugins (availablePlugins: builtins.attrValues availablePlugins)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e2b5c246f7f..514702069863 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3193,6 +3193,10 @@ with pkgs;
 
   libpsm2 = callPackage ../os-specific/linux/libpsm2 { };
 
+  openstackclient = callPackage ../tools/admin/openstackclient { };
+
+  openstackclientFull = callPackage ../tools/admin/openstackclient/full.nix { };
+
   optar = callPackage ../tools/graphics/optar {};
 
   obinskit = callPackage ../applications/misc/obinskit {};
