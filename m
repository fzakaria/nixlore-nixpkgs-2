From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.langchainplus-sdk: init at 0.0.6
Date: Wed, 07 Jun 2023 16:49:12 +0000
Message-ID: <236479.patch.0945bd431a52@nixpkgs.nixlore.dev>
In-Reply-To: <236479@nixpkgs.nixlore.dev>
References: <236479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236479/commits/0945bd431a52143e03d775fecfbc5f8eb632d3c2
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../langchainplus-sdk/default.nix             | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/langchainplus-sdk/default.nix

diff --git a/pkgs/development/python-modules/langchainplus-sdk/default.nix b/pkgs/development/python-modules/langchainplus-sdk/default.nix
new file mode 100644
index 000000000000..fc1cf5430327
--- /dev/null
+++ b/pkgs/development/python-modules/langchainplus-sdk/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, poetry-core
+, pydantic
+, pythonOlder
+, requests
+, tenacity
+}:
+
+buildPythonPackage rec {
+  pname = "langchainplus-sdk";
+  version = "0.0.6";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "langchainplus_sdk";
+    hash = "sha256-yRGpj9LQK6pI90K31wD9alXxHJpUXuXWawiCWUDJoy4=";
+  };
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  propagatedBuildInputs = [
+    pydantic
+    requests
+    tenacity
+  ];
+
+  # upstrem has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "langchainplus_sdk"
+  ];
+
+  meta = {
+    description = "Client library to connect to the LangChainPlus LLM Tracing and Evaluation Platform";
+    homepage = "https://pypi.org/project/langchainplus-sdk/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ natsukium ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3a1693f83d0e..8940f36feef8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5519,6 +5519,8 @@ self: super: with self; {
 
   langchain = callPackage ../development/python-modules/langchain { };
 
+  langchainplus-sdk = callPackage ../development/python-modules/langchainplus-sdk { };
+
   langcodes = callPackage ../development/python-modules/langcodes { };
 
   langdetect = callPackage ../development/python-modules/langdetect { };
