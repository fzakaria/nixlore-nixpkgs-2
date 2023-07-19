From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.stability-sdk: init at 0.8.3
Date: Wed, 19 Jul 2023 18:11:24 +0000
Message-ID: <244394.patch.256d1eba15b9@nixpkgs.nixlore.dev>
In-Reply-To: <244394@nixpkgs.nixlore.dev>
References: <244394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244394/commits/256d1eba15b9705a00873a12f0f749c440b9132d
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/stability-sdk/default.nix  | 76 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/python-modules/stability-sdk/default.nix

diff --git a/pkgs/development/python-modules/stability-sdk/default.nix b/pkgs/development/python-modules/stability-sdk/default.nix
new file mode 100644
index 000000000000..b4ab86e98eab
--- /dev/null
+++ b/pkgs/development/python-modules/stability-sdk/default.nix
@@ -0,0 +1,76 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+
+, pillow
+, grpcio
+, grpcio-tools
+, python-dotenv
+, param
+, protobuf
+
+, keyframed
+, numpy
+, opencv4
+
+, pytestCheckHook
+, grpcio-testing
+}:
+
+buildPythonPackage rec {
+  pname = "stability-sdk";
+  version = "0.8.3";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "Stability-AI";
+    repo = "stability-sdk";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-b1hUGj+6ZBv896MVVfFhaM6Y6N1Bn0+bsu0p2jPurDY=";
+    fetchSubmodules = true;
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+          --replace "grpcio==1.53.0" "grpcio" \
+          --replace "grpcio-tools==1.53.0" "grpcio-tools"
+  '';
+
+  propagatedBuildInputs = [
+    pillow
+    grpcio
+    grpcio-tools
+    python-dotenv
+    param
+    protobuf
+  ];
+
+  passthru.optional-dependencies = {
+    anim = [
+      keyframed
+      numpy
+      opencv4
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ] ++ passthru.optional-dependencies.anim;
+
+  # Don't check tests in git submodules
+  disabledTestPaths = [
+    "src/stability_sdk/interfaces"
+  ];
+
+  pythonImportsCheck = [
+    "stability_sdk"
+  ];
+
+  meta = {
+    homepage = "https://stability.ai";
+    description = "Python SDK for interacting with stability.ai APIs";
+    changelog = "https://github.com/Stability-AI/stability-sdk/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tomasajt ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e3bf3beeee6d..6a1314b4c952 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12005,6 +12005,8 @@ self: super: with self; {
 
   sslib = callPackage ../development/python-modules/sslib { };
 
+  stability-sdk = callPackage ../development/python-modules/stability-sdk { };
+
   stack-data = callPackage ../development/python-modules/stack-data { };
 
   stanza = callPackage ../development/python-modules/stanza { };
