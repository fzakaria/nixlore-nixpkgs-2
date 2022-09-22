From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.elastic-transport: init at 8.4.0
Date: Thu, 22 Sep 2022 00:19:23 +0000
Message-ID: <192340.patch.d9f84d89bb35@nixpkgs.nixlore.dev>
In-Reply-To: <192340@nixpkgs.nixlore.dev>
References: <192340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192340/commits/d9f84d89bb35ec0afd0557758943f05988baf5c4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elastic-transport/default.nix             | 93 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 95 insertions(+)
 create mode 100644 pkgs/development/python-modules/elastic-transport/default.nix

diff --git a/pkgs/development/python-modules/elastic-transport/default.nix b/pkgs/development/python-modules/elastic-transport/default.nix
new file mode 100644
index 000000000000..ab66f4bebefd
--- /dev/null
+++ b/pkgs/development/python-modules/elastic-transport/default.nix
@@ -0,0 +1,93 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+
+# docs
+, furo
+, sphinx-autodoc-typehints
+, sphinxHook
+
+# propagates
+, certifi
+, urllib3
+
+# tests
+, aiohttp
+, mock
+, pytest-asyncio
+, pytest-httpserver
+, pytest-mock
+, requests
+, pytestCheckHook
+, trustme
+}:
+
+buildPythonPackage rec {
+  pname = "elastic-transport";
+  version = "8.4.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "elastic";
+    repo = "elastic-transport-python";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-rZdl2gjY5Yg2Ls777tj12pPATMn//xVvEM4wkrZ3qUY=";
+  };
+
+  postPatch = ''
+    sed -i '/addopts/d' setup.cfg
+  '';
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  nativeBuildInputs = [
+    furo
+    sphinx-autodoc-typehints
+    sphinxHook
+  ];
+
+  sphinxRoot = "docs/sphinx";
+
+  propgatedBuildInputs = [
+    certifi
+    urllib3
+  ];
+
+  checkInputs = [
+    aiohttp
+    mock
+    pytest-asyncio
+    pytest-httpserver
+    pytest-mock
+    pytestCheckHook
+    requests
+    trustme
+  ];
+
+  disabledTests = [
+    # network access
+    "test_unsupported_tls_versions"
+    "test_supported_tls_versions"
+    "test_assert_fingerprint_in_cert_chain"
+    "test_assert_fingerprint_in_cert_chain_failure"
+    "test_ssl_assert_fingerprint"
+    "test_head"
+    "test_custom_user_agent"
+    "test_custom_headers"
+    "test_default_headers"
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/elastic/elastic-transport-python/releases/tag/v${version}";
+    description = "Transport classes and utilities shared among Python Elastic client libraries";
+    homepage = "https://github.com/elastic/elastic-transport-python";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c9f094990292..2c183f60541a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2914,6 +2914,8 @@ in {
 
   elastic-apm = callPackage ../development/python-modules/elastic-apm { };
 
+  elastic-transport = callPackage ../development/python-modules/elastic-transport { };
+
   elasticsearch = callPackage ../development/python-modules/elasticsearch { };
 
   elasticsearch-dsl = callPackage ../development/python-modules/elasticsearch-dsl { };
