From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.tagoio-sdk: init at 4.1.1
Date: Tue, 27 Jun 2023 09:15:14 +0000
Message-ID: <240080.patch.a9ec48059dde@nixpkgs.nixlore.dev>
In-Reply-To: <240080@nixpkgs.nixlore.dev>
References: <240080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240080/commits/a9ec48059dde871b91b8fd559da75066c4a72e3d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tagoio-sdk/default.nix     | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/tagoio-sdk/default.nix

diff --git a/pkgs/development/python-modules/tagoio-sdk/default.nix b/pkgs/development/python-modules/tagoio-sdk/default.nix
new file mode 100644
index 000000000000..e6b9ab2d7216
--- /dev/null
+++ b/pkgs/development/python-modules/tagoio-sdk/default.nix
@@ -0,0 +1,61 @@
+{ lib
+, aiohttp
+, buildPythonPackage
+, fetchFromGitHub
+, poetry-core
+, pytestCheckHook
+, python-dateutil
+, python-socketio
+, pythonOlder
+, pythonRelaxDepsHook
+, requests
+, requests-mock
+}:
+
+buildPythonPackage rec {
+  pname = "tagoio-sdk";
+  version = "4.1.1";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "tago-io";
+    repo = "sdk-python";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-GHjkw7B/T+XZ3F3XCI0INpx9NWjORr0lbuGse/W25wY=";
+  };
+
+  pythonRelaxDeps = [
+    "requests"
+  ];
+
+  nativeBuildInputs = [
+    poetry-core
+    pythonRelaxDepsHook
+  ];
+
+  propagatedBuildInputs = [
+    aiohttp
+    python-dateutil
+    python-socketio
+    requests
+  ];
+
+  nativeCheckInputs = [
+    requests-mock
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "tagoio_sdk"
+  ];
+
+  meta = with lib; {
+    description = "Module for interacting with Tago.io";
+    homepage = "https://github.com/tago-io/sdk-python";
+    changelog = "https://github.com/tago-io/sdk-python/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5a8949202ad9..f9014ecad102 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11977,6 +11977,8 @@ self: super: with self; {
 
   tago = callPackage ../development/python-modules/tago { };
 
+  tagoio-sdk = callPackage ../development/python-modules/tagoio-sdk { };
+
   tahoma-api = callPackage ../development/python-modules/tahoma-api { };
 
   tailer = callPackage ../development/python-modules/tailer { };
