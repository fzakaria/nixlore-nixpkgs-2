From: "Sam Rose" <sam@floxdev.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pysimdjson: 5.0.2
Date: Fri, 27 Jan 2023 02:37:58 +0000
Message-ID: <212882.patch.1ec8d8a97bcc@nixpkgs.nixlore.dev>
In-Reply-To: <212882@nixpkgs.nixlore.dev>
References: <212882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212882/commits/1ec8d8a97bcc95ac0a21a6ea4274715d7b7f01fc
X-GitHub-Login: samrose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysimdjson/default.nix     | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/pysimdjson/default.nix

diff --git a/pkgs/development/python-modules/pysimdjson/default.nix b/pkgs/development/python-modules/pysimdjson/default.nix
new file mode 100644
index 000000000000..42a1fa015491
--- /dev/null
+++ b/pkgs/development/python-modules/pysimdjson/default.nix
@@ -0,0 +1,28 @@
+{ lib, stdenv, python3Packages, fetchFromGitHub, simdjson }:
+
+python3Packages.buildPythonPackage rec {
+  pname = "pysimdjson";
+  version = "5.0.2";
+
+  src = fetchFromGitHub {
+    owner = "TkTech";
+    repo = pname;
+    rev = "6b3e58dca8f2c5505e4e90d5083e05c356809022";
+    hash = "sha256-m2wTKsPF/05v8TuqrzrjvJXyxl7WBartWrZyTS0WGL4=";
+  };
+
+  buildInputs = [
+      simdjson
+  ];
+
+  doCheck = false;
+  
+  meta = with lib; {
+    description = "pysimdjson";
+    homepage = "https://pysimdjson.tkte.ch/";
+    maintainers = with maintainers; [ samrose ];
+    license = licenses.mit;
+    platforms = platforms.linux;
+  };
+
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dfe3c6d30bd0..914c3a07fb44 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8768,6 +8768,8 @@ self: super: with self; {
 
   pysigset = callPackage ../development/python-modules/pysigset { };
 
+  pysimdjson = callPackage ../development/python-modules/pysimdjson { };
+  
   pysimplegui = callPackage ../development/python-modules/pysimplegui { };
 
   pysingleton = callPackage ../development/python-modules/pysingleton { };
