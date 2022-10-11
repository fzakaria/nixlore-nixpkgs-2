From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.botorch: init at 0.8.5
Date: Tue, 11 Oct 2022 13:52:43 +0000
Message-ID: <195526.patch.33be98c31de9@nixpkgs.nixlore.dev>
In-Reply-To: <195526@nixpkgs.nixlore.dev>
References: <195526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195526/commits/33be98c31de9e1a2c65cc839ccedffe722cb9aeb
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/botorch/default.nix        | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/botorch/default.nix

diff --git a/pkgs/development/python-modules/botorch/default.nix b/pkgs/development/python-modules/botorch/default.nix
new file mode 100644
index 000000000000..ac31c7fdd9a1
--- /dev/null
+++ b/pkgs/development/python-modules/botorch/default.nix
@@ -0,0 +1,51 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, gpytorch
+, linear_operator
+, multipledispatch
+, pyro-ppl
+, setuptools-scm
+, torch
+, scipy
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "botorch";
+  version = "0.8.5";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "pytorch";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-VcNHgfk8OfLJseQxHksycWuCPCudCtOdcRV0XnxHSfU=";
+  };
+
+  buildInputs = [
+    setuptools-scm
+  ];
+  propagatedBuildInputs = [
+    gpytorch
+    linear_operator
+    multipledispatch
+    pyro-ppl
+    scipy
+    torch
+  ];
+
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+  pythonImportsCheck = [ "botorch" ];
+
+  meta = with lib; {
+    description = "Bayesian Optimization in PyTorch";
+    homepage = "https://botorch.org";
+    license = licenses.mit;
+    maintainers = with maintainers; [ veprbl ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0ce85ba52563..2a26bafde61b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1435,6 +1435,8 @@ self: super: with self; {
 
   botocore = callPackage ../development/python-modules/botocore { };
 
+  botorch = callPackage ../development/python-modules/botorch { };
+
   bottle = callPackage ../development/python-modules/bottle { };
 
   bottleneck = callPackage ../development/python-modules/bottleneck { };
