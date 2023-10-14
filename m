From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/32] analytics-python
Date: Sat, 14 Oct 2023 00:13:28 +0000
Message-ID: <260968.patch.8496f77e66be@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/8496f77e66becd0845edb6d6b316f8751fd34718
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../analytics-python/default.nix              | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/analytics-python/default.nix

diff --git a/pkgs/development/python-modules/analytics-python/default.nix b/pkgs/development/python-modules/analytics-python/default.nix
new file mode 100644
index 000000000000..6c75a820c9ce
--- /dev/null
+++ b/pkgs/development/python-modules/analytics-python/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, requests
+, monotonic
+, backoff
+, python-dateutil
+}:
+
+buildPythonPackage rec {
+  pname = "analytics-python";
+  version = "1.4.0";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "plFBq25H2zlvW8Vwix25P/mpmILYH+gIIor9Xrtt/l8=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace '"backoff==1.10.0"' '"backoff>=1.10.0,<3"'
+  '';
+
+  propagatedBuildInputs = [
+    monotonic
+    requests
+    backoff
+    python-dateutil
+  ];
+
+  # Almost all tests run against a hosted API, and the few that are mocked are hard to cherry-pick
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "analytics"
+    "analytics.client"
+    "analytics.consumer"
+    "analytics.request"
+    "analytics.utils"
+    "analytics.version"
+  ];
+
+  meta = with lib; {
+    homepage = "https://segment.com/libraries/python";
+    description = "Hassle-free way to integrate analytics into any python application";
+    license = licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 957f84a120b9..6397e6b00679 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -512,6 +512,8 @@ self: super: with self; {
 
   amqtt = callPackage ../development/python-modules/amqtt { };
 
+  analytics-python = callPackage ../development/python-modules/analytics-python { };
+
   ancp-bids = callPackage ../development/python-modules/ancp-bids { };
 
   android-backup = callPackage ../development/python-modules/android-backup { };
