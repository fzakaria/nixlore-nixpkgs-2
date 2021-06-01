From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hap-python: 3.4.1 -> 3.5.0
Date: Tue, 01 Jun 2021 10:24:33 +0000
Message-ID: <125193.patch.21c07b794f72@nixpkgs.nixlore.dev>
In-Reply-To: <125193@nixpkgs.nixlore.dev>
References: <125193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125193/commits/21c07b794f7289f34f1eb386f03253ee44782bdf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/HAP-python/default.nix     | 70 -------------------
 .../python-modules/hap-python/default.nix     | 70 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 72 insertions(+), 71 deletions(-)
 delete mode 100644 pkgs/development/python-modules/HAP-python/default.nix
 create mode 100644 pkgs/development/python-modules/hap-python/default.nix

diff --git a/pkgs/development/python-modules/HAP-python/default.nix b/pkgs/development/python-modules/HAP-python/default.nix
deleted file mode 100644
index 8380832abd67..000000000000
--- a/pkgs/development/python-modules/HAP-python/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{ lib
-, buildPythonPackage
-, base36
-, cryptography
-, curve25519-donna
-, ecdsa
-, ed25519
-, fetchFromGitHub
-, h11
-, pyqrcode
-, pytest-asyncio
-, pytest-timeout
-, pytestCheckHook
-, pythonOlder
-, zeroconf
-}:
-
-buildPythonPackage rec {
-  pname = "HAP-python";
-  version = "3.4.1";
-  disabled = pythonOlder "3.5";
-
-  # pypi package does not include tests
-  src = fetchFromGitHub {
-    owner = "ikalchev";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-tZ6Zwlx5J62Xqpxxmt8Phdd9ngtKYhP/p3uor1dRfK8=";
-  };
-
-  propagatedBuildInputs = [
-    base36
-    cryptography
-    curve25519-donna
-    ecdsa
-    ed25519
-    h11
-    pyqrcode
-    zeroconf
-  ];
-
-  checkInputs = [
-    pytest-asyncio
-    pytest-timeout
-    pytestCheckHook
-  ];
-
-  # Disable tests requiring network access
-  disabledTestPaths = [
-    "tests/test_accessory_driver.py"
-    "tests/test_hap_handler.py"
-    "tests/test_hap_protocol.py"
-  ];
-
-  disabledTests = [
-    "test_persist_and_load"
-    "test_we_can_connect"
-    "test_idle_connection_cleanup"
-    "test_we_can_start_stop"
-    "test_push_event"
-    "test_bridge_run_stop"
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/ikalchev/HAP-python";
-    description = "HomeKit Accessory Protocol implementation in python";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ oro ];
-  };
-}
diff --git a/pkgs/development/python-modules/hap-python/default.nix b/pkgs/development/python-modules/hap-python/default.nix
new file mode 100644
index 000000000000..946f0039a0af
--- /dev/null
+++ b/pkgs/development/python-modules/hap-python/default.nix
@@ -0,0 +1,70 @@
+{ lib
+, buildPythonPackage
+, base36
+, cryptography
+, curve25519-donna
+, ecdsa
+, ed25519
+, fetchFromGitHub
+, h11
+, pyqrcode
+, pytest-asyncio
+, pytest-timeout
+, pytestCheckHook
+, pythonOlder
+, zeroconf
+}:
+
+buildPythonPackage rec {
+  pname = "hap-python";
+  version = "3.5.0";
+  disabled = pythonOlder "3.5";
+
+  # pypi package does not include tests
+  src = fetchFromGitHub {
+    owner = "ikalchev";
+    repo = "HAP-python";
+    rev = "v${version}";
+    sha256 = "1vzlfx0gpidl0rzv4z94pziwm6rj4lrilly5pykgq984y708pcqf";
+  };
+
+  propagatedBuildInputs = [
+    base36
+    cryptography
+    curve25519-donna
+    ecdsa
+    ed25519
+    h11
+    pyqrcode
+    zeroconf
+  ];
+
+  checkInputs = [
+    pytest-asyncio
+    pytest-timeout
+    pytestCheckHook
+  ];
+
+  # Disable tests requiring network access
+  disabledTestPaths = [
+    "tests/test_accessory_driver.py"
+    "tests/test_hap_handler.py"
+    "tests/test_hap_protocol.py"
+  ];
+
+  disabledTests = [
+    "test_persist_and_load"
+    "test_we_can_connect"
+    "test_idle_connection_cleanup"
+    "test_we_can_start_stop"
+    "test_push_event"
+    "test_bridge_run_stop"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/ikalchev/HAP-python";
+    description = "HomeKit Accessory Protocol implementation in python";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ oro ];
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 09773441e335..46c73a18e0b8 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -36,4 +36,5 @@ mapAliases ({
   smart_open = smart-open; # added 2021-03-14
   google_api_python_client = google-api-python-client; # added 2021-03-19
   googleapis_common_protos = googleapis-common-protos; # added 2021-03-19
+  HAP-python = hap-python; # added 2021-06-01
 })
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5be41683de84..c767e66c3b8d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3075,7 +3075,7 @@ in {
 
   handout = callPackage ../development/python-modules/handout { };
 
-  HAP-python = callPackage ../development/python-modules/HAP-python { };
+  hap-python = callPackage ../development/python-modules/hap-python { };
 
   hass-nabucasa = callPackage ../development/python-modules/hass-nabucasa { };
 
