From: "Lars Rasmusson" <Lars.Rasmusson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain: init at 0.0.105
Date: Thu, 09 Mar 2023 16:37:25 +0000
Message-ID: <220360.patch.b7770b3ac851@nixpkgs.nixlore.dev>
In-Reply-To: <220360@nixpkgs.nixlore.dev>
References: <220360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220360/commits/b7770b3ac8512b6db0e1d681aedae447bd19478b
X-GitHub-Login: larsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain/default.nix      | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/langchain/default.nix

diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
new file mode 100644
index 000000000000..7edb89f59036
--- /dev/null
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, mypy
+, tenacity
+, marshmallow
+, greenlet
+, pip
+, pyyaml
+, numpy
+, aiohttp
+, pydantic
+, sqlalchemy
+, urllib3
+, typing-inspect
+, certifi
+, requests
+, marshmallow-enum
+, dataclasses-json
+}:
+
+buildPythonPackage rec {
+    pname = "langchain";
+    version = "0.0.105";
+
+    src = fetchPypi {
+      inherit pname version;
+      hash = "sha256-YZBU2vLrXLaTsOQ3o1Y6j8UaJFy9/EBN1WMvnApEuLU=";
+    };
+
+    propagatedBuildInputs =
+      [
+        mypy
+        tenacity
+        marshmallow
+        greenlet
+        pip
+        pyyaml
+        numpy
+        aiohttp
+        pydantic
+        sqlalchemy
+        urllib3
+        typing-inspect
+        certifi
+        requests
+        marshmallow-enum
+        dataclasses-json
+    ];
+
+    doCheck = false;
+
+    meta = with lib; {
+      homepage = "https://github.com/hwchase17/langchain";
+      description = "Building applications with LLMs through composability";
+      license = licenses.mit;
+      maintainers = with maintainers; [ larsr ];
+    };
+  }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d952fd9aebcb..94961de43840 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5272,6 +5272,8 @@ self: super: with self; {
 
   labmath = callPackage ../development/python-modules/labmath { };
 
+  langchain = callPackage ../development/python-modules/langchain { };
+
   langcodes = callPackage ../development/python-modules/langcodes { };
 
   langdetect = callPackage ../development/python-modules/langdetect { };
