From: "Akshat Agarwal" <hey@akshat.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.protoc-gen-swagger: init at b572618d0aadcef63224bf85ebba05270b573a53
Date: Sun, 04 Jun 2023 13:00:57 +0000
Message-ID: <235928.patch.75dd5ad799c3@nixpkgs.nixlore.dev>
In-Reply-To: <235928@nixpkgs.nixlore.dev>
References: <235928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235928/commits/75dd5ad799c36a1f6f1edb396aca111e1920e661
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../protoc-gen-swagger/default.nix            | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/protoc-gen-swagger/default.nix

diff --git a/pkgs/development/python-modules/protoc-gen-swagger/default.nix b/pkgs/development/python-modules/protoc-gen-swagger/default.nix
new file mode 100644
index 000000000000..1b0c0aaa0c22
--- /dev/null
+++ b/pkgs/development/python-modules/protoc-gen-swagger/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pytestCheckHook
+, protobuf
+, pythonOlder
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "protoc-gen-swagger";
+  version = "b572618d0aadcef63224bf85ebba05270b573a53";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "universe-proton";
+    repo = pname;
+    rev = version;
+    hash = "sha256-ooY0W+bgkmrI4lvqile4/4016LJsx5c6gc4rnVmNtVU=";
+  };
+
+  propagatedBuildInputs = [
+    setuptools
+    protobuf
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "protoc_gen_swagger"
+  ];
+
+  meta = with lib; {
+    description = "A python package for swagger annotation proto files";
+    homepage = "https://github.com/universe-proton/protoc-gen-swagger";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ humancalico ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9f21f623872f..de749e53daff 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8028,6 +8028,8 @@ self: super: with self; {
 
   protobuf3-to-dict = callPackage ../development/python-modules/protobuf3-to-dict { };
 
+  protoc-gen-swagger = callPackage ../development/python-modules/protoc-gen-swagger { };
+
   proton-client = callPackage ../development/python-modules/proton-client { };
 
   protonup-ng = callPackage ../development/python-modules/protonup-ng { };
