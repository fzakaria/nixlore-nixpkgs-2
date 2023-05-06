From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python310Packages.webdriver-manager: init at 3.8.6
Date: Sat, 06 May 2023 17:22:36 +0000
Message-ID: <230370.patch.8c4466cd3020@nixpkgs.nixlore.dev>
In-Reply-To: <230370@nixpkgs.nixlore.dev>
References: <230370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230370/commits/8c4466cd3020099484f0dcf11bf94bf12a7f2d90
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../webdriver-manager/default.nix             | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/webdriver-manager/default.nix

diff --git a/pkgs/development/python-modules/webdriver-manager/default.nix b/pkgs/development/python-modules/webdriver-manager/default.nix
new file mode 100644
index 000000000000..1c8ca1db52d7
--- /dev/null
+++ b/pkgs/development/python-modules/webdriver-manager/default.nix
@@ -0,0 +1,59 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  requests,
+  python-dotenv,
+  tqdm,
+  packaging,
+  pytestCheckHook,
+  selenium,
+}:
+
+buildPythonPackage rec {
+  pname = "webdriver-manager";
+  version = "3.8.6";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "webdriver_manager";
+    hash = "sha256-7niNOJuPRSIqimL285tXk2Ch+Hvkba1tqJkYNUrzznM=";
+  };
+
+  propagatedBuildInputs = [
+    requests
+    python-dotenv
+    tqdm
+    packaging
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    selenium
+  ];
+
+  # Disabling these tests since they require network
+  disabledTests = [
+    "test_custom_http_client"
+    "test_silent_global_logs"
+    "test_cuncurent_1"
+    "test_cuncurent_2"
+    "test_brave_driver"
+    "test_chrome_driver"
+    "test_chromium_driver"
+    "test_downloader"
+    "test_edge_driver"
+    "test_firefox_manager"
+    "test_ie_driver"
+    "test_opera_manager"
+  ];
+
+  meta = {
+    changelog = "https://github.com/SergeyPirogov/webdriver_manager/blob/${version}/CHANGELOG.md";
+    description = "A Python library that simplifies management of binary drivers for browsers";
+    homepage = "https://github.com/SergeyPirogov/webdriver_manager";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a7e9db3fe10b..8987502f997a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12808,6 +12808,8 @@ self: super: with self; {
 
   webdavclient3 = callPackage ../development/python-modules/webdavclient3 { };
 
+  webdriver-manager = callPackage ../development/python-modules/webdriver-manager { };
+
   webencodings = callPackage ../development/python-modules/webencodings { };
 
   webexteamssdk = callPackage ../development/python-modules/webexteamssdk { };
