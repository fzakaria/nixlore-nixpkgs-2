From: "clerie" <git@clerie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.ywsd: init at 0.13.1
Date: Thu, 14 Sep 2023 16:28:34 +0000
Message-ID: <255142.patch.be498ef234bd@nixpkgs.nixlore.dev>
In-Reply-To: <255142@nixpkgs.nixlore.dev>
References: <255142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255142/commits/be498ef234bd3b8202c78623f627fba0ba55aa8d
X-GitHub-Login: clerie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ywsd/default.nix           | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/ywsd/default.nix

diff --git a/pkgs/development/python-modules/ywsd/default.nix b/pkgs/development/python-modules/ywsd/default.nix
new file mode 100644
index 000000000000..427b1fc7e00e
--- /dev/null
+++ b/pkgs/development/python-modules/ywsd/default.nix
@@ -0,0 +1,54 @@
+{ lib
+, aiopg
+, aiohttp
+, buildPythonPackage
+, fetchFromGitHub
+, python-yate
+, pyyaml
+, sqlalchemy
+}:
+
+buildPythonPackage rec {
+  pname = "ywsd";
+  version = "0.13.1";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "eventphone";
+    repo = "ywsd";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-eNDRhnXQYnlxRJ5xfJ6nlYALoJd2ecdLmRTwBS2/H6A=";
+  };
+
+  propagatedBuildInputs = [
+    aiopg
+    aiohttp
+    python-yate
+    pyyaml
+    # ywsd requires sqlalchemy 1.4.x
+    (sqlalchemy.overridePythonAttrs (oldAttrs: rec {
+      version = "1.4.49";
+      src = fetchFromGitHub {
+        owner = "sqlalchemy";
+        repo = "sqlalchemy";
+        rev = "refs/tags/rel_${lib.replaceStrings [ "." ] [ "_" ] version}";
+        hash = "sha256-v7xHfN8we7BZ1eQwrQ/jMnlWgxsmrdYPsHpAFeS9Fhg=";
+      };
+      doCheck = false;
+    }))
+  ];
+
+  # tests are officially not supported by upstream and require docker
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "ywsd"
+  ];
+
+  meta = with lib; {
+    description = "Yate routing engine for event telephone networks";
+    homepage = "https://github.com/eventphone/ywsd";
+    license = with licenses; [ agpl3 ];
+    maintainers = with maintainers; [ clerie ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 01cf514cba7c..ccdaa4fccb29 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14172,6 +14172,8 @@ self: super: with self; {
 
   yubico-client = callPackage ../development/python-modules/yubico-client { };
 
+  ywsd = callPackage ../development/python-modules/ywsd { };
+
   z3c-checkversions = callPackage ../development/python-modules/z3c-checkversions { };
 
   z3 = (toPythonModule (pkgs.z3.override {
