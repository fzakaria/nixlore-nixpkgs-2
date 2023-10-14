From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/32] rwkv
Date: Sat, 14 Oct 2023 00:13:58 +0000
Message-ID: <260968.patch.9f7affd16177@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/9f7affd16177ebf08366953ff387c2fe0db17265
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rwkv/default.nix           | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/rwkv/default.nix

diff --git a/pkgs/development/python-modules/rwkv/default.nix b/pkgs/development/python-modules/rwkv/default.nix
new file mode 100644
index 000000000000..fd09aa30e7ba
--- /dev/null
+++ b/pkgs/development/python-modules/rwkv/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, tokenizers
+}:
+
+buildPythonPackage rec {
+  pname = "rwkv";
+  version = "0.7.4";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-35hoK+o0xE+Pcc3V7G/+c8rOpQL1Xwj3JbAU3oIHM+Y=";
+  };
+
+  propagatedBuildInputs = [
+    setuptools
+    tokenizers
+  ];
+
+  pythonImportsCheck = [ "rwkv" ];
+
+  meta = with lib; {
+    description = "The RWKV Language Model";
+    homepage = "https://github.com/BlinkDL/ChatRWKV";
+    license = licenses.asl20;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4b68bafa03a6..66cad29ba855 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12556,6 +12556,8 @@ self: super: with self; {
 
   ruyaml = callPackage ../development/python-modules/ruyaml { };
 
+  rwkv = callPackage ../development/python-modules/rwkv { };
+
   rx = callPackage ../development/python-modules/rx { };
 
   rxv = callPackage ../development/python-modules/rxv { };
