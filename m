From: "Dylan M. Taylor" <dylan@dylanmtaylor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meraki: init at 1.30.0
Date: Tue, 21 Mar 2023 00:50:07 +0000
Message-ID: <222268.patch.c15de9948fa6@nixpkgs.nixlore.dev>
In-Reply-To: <222268@nixpkgs.nixlore.dev>
References: <222268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222268/commits/c15de9948fa65c366ac8ed323244694325ce0fc7
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Lily Foster <lily@lily.flowers>
---
 .../python-modules/meraki/default.nix         | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/meraki/default.nix

diff --git a/pkgs/development/python-modules/meraki/default.nix b/pkgs/development/python-modules/meraki/default.nix
new file mode 100644
index 000000000000..4e748e013198
--- /dev/null
+++ b/pkgs/development/python-modules/meraki/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, aiohttp
+, requests
+}:
+
+buildPythonPackage rec {
+  pname = "meraki";
+  version = "1.30.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-s26xGwWSWB+qpOTUe8IYo53ywYOaaUWjDznFqpmRlak=";
+  };
+
+  propagatedBuildInputs = [
+    aiohttp
+    requests
+  ];
+
+  pythonImportsCheck = [
+    "meraki"
+  ];
+
+  meta = with lib; {
+    description = "Provides all current Meraki dashboard API calls to interface with the Cisco Meraki cloud-managed platform";
+    homepage = "https://github.com/meraki/dashboard-api-python";
+    license = licenses.mit;
+    maintainers = with maintainers; [ dylanmtaylor ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ea03a7473a19..b8baf650d449 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5949,6 +5949,8 @@ self: super: with self; {
 
   memory_profiler = callPackage ../development/python-modules/memory_profiler { };
 
+  meraki = callPackage ../development/python-modules/meraki { };
+
   mercantile = callPackage ../development/python-modules/mercantile { };
 
   mercurial = toPythonModule (pkgs.mercurial.override {
