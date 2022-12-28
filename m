From: "Lars Rasmusson" <Lars.Rasmusson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.thermo: init at 0.2.23
Date: Wed, 28 Dec 2022 17:11:26 +0000
Message-ID: <208130.patch.7bbddbdc9f52@nixpkgs.nixlore.dev>
In-Reply-To: <208130@nixpkgs.nixlore.dev>
References: <208130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208130/commits/7bbddbdc9f52b0a1836f21c2e52c94ff2eca9ca4
X-GitHub-Login: larsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/thermo/default.nix         | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/thermo/default.nix

diff --git a/pkgs/development/python-modules/thermo/default.nix b/pkgs/development/python-modules/thermo/default.nix
new file mode 100644
index 000000000000..811ca49d7af4
--- /dev/null
+++ b/pkgs/development/python-modules/thermo/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, numpy
+, pandas
+, scipy
+, fluids
+, chemicals
+, coolprop
+}:
+buildPythonPackage rec {
+  pname = "thermo";
+  version = "0.2.23";
+
+  src = fetchFromGitHub {
+    owner = "CalebBell";
+    repo = "thermo";
+    rev = "refs/tags/${version}";
+    hash = "sha256-n58EdLW9PGj3MWugvqd4/yS53ZdChqhG6K+0Oeb+rAc=";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    pandas
+    scipy
+    coolprop
+    fluids
+    chemicals
+
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/CalebBell/thermo";
+    description = "Thermodynamics and Phase Equilibrium component of Chemical Engineering Design Library (ChEDL)";
+    license = licenses.mit;
+    maintainers = with maintainers; [ larsr ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 151ae96c617d..d9972b439d3f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11173,6 +11173,8 @@ self: super: with self; {
     cudnnSupport = false;
   };
 
+  thermo = callPackage ../development/python-modules/thermo { };
+
   thermobeacon-ble = callPackage ../development/python-modules/thermobeacon-ble { };
 
   thermopro-ble = callPackage ../development/python-modules/thermopro-ble { };
