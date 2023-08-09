From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.async-timeout: rename folder to match attribute name
Date: Wed, 09 Aug 2023 04:22:36 +0000
Message-ID: <248083.patch.750b5a3211ea@nixpkgs.nixlore.dev>
In-Reply-To: <248083@nixpkgs.nixlore.dev>
References: <248083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248083/commits/750b5a3211ea7b33c07d52b852190c5833580b6b
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/async-timeout/default.nix  | 31 +++++++++++++++++++
 .../python-modules/async_timeout/default.nix  | 31 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 32 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/development/python-modules/async-timeout/default.nix
 delete mode 100644 pkgs/development/python-modules/async_timeout/default.nix

diff --git a/pkgs/development/python-modules/async-timeout/default.nix b/pkgs/development/python-modules/async-timeout/default.nix
new file mode 100644
index 000000000000..55297bea9cbd
--- /dev/null
+++ b/pkgs/development/python-modules/async-timeout/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, pythonOlder
+, typing-extensions
+}:
+
+buildPythonPackage rec {
+  pname = "async-timeout";
+  version = "4.0.2";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-IWPhZA3bUreoyA0KZ6CFh+XSRcycVTp0qEcFa8KXaxU=";
+  };
+
+  propagatedBuildInputs = [
+    typing-extensions
+  ];
+
+  # Circular dependency on aiohttp
+  doCheck = false;
+
+  meta = {
+    description = "Timeout context manager for asyncio programs";
+    homepage = "https://github.com/aio-libs/async_timeout/";
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/development/python-modules/async_timeout/default.nix b/pkgs/development/python-modules/async_timeout/default.nix
deleted file mode 100644
index 2a67ed1d6710..000000000000
--- a/pkgs/development/python-modules/async_timeout/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib
-, fetchPypi
-, buildPythonPackage
-, pythonOlder
-, typing-extensions
-}:
-
-buildPythonPackage rec {
-  pname = "async-timeout";
-  version = "4.0.2";
-
-  disabled = pythonOlder "3.6";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "2163e1640ddb52b7a8c80d0a67a08587e5d245cc9c553a74a847056bc2976b15";
-  };
-
-  propagatedBuildInputs = [
-    typing-extensions
-  ];
-
-  # Circular dependency on aiohttp
-  doCheck = false;
-
-  meta = {
-    description = "Timeout context manager for asyncio programs";
-    homepage = "https://github.com/aio-libs/async_timeout/";
-    license = lib.licenses.asl20;
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ca9ab2d49599..dc3dc098e164 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -776,7 +776,7 @@ self: super: with self; {
 
   asynctest = callPackage ../development/python-modules/asynctest { };
 
-  async-timeout = callPackage ../development/python-modules/async_timeout { };
+  async-timeout = callPackage ../development/python-modules/async-timeout { };
 
   async-tkinter-loop = callPackage ../development/python-modules/async-tkinter-loop { };
 
