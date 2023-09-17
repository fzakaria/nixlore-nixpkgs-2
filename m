From: "Maksym Balatsko" <maksym.balatsko-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.gluonts: init at 0.13.5
Date: Sun, 17 Sep 2023 13:46:09 +0000
Message-ID: <255682.patch.1006dcd76a0a@nixpkgs.nixlore.dev>
In-Reply-To: <255682@nixpkgs.nixlore.dev>
References: <255682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255682/commits/1006dcd76a0a126b020fa9c941c300676f9d278e
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gluonts/default.nix        | 126 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 128 insertions(+)
 create mode 100644 pkgs/development/python-modules/gluonts/default.nix

diff --git a/pkgs/development/python-modules/gluonts/default.nix b/pkgs/development/python-modules/gluonts/default.nix
new file mode 100644
index 000000000000..8766daa4da83
--- /dev/null
+++ b/pkgs/development/python-modules/gluonts/default.nix
@@ -0,0 +1,126 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, numpy
+, pandas
+, pydantic
+, tqdm
+, toolz
+, typing-extensions
+, pyarrow
+, torch
+, pytorch-lightning
+, protobuf
+, scipy
+, flask
+, orjson
+, prophet
+, cpflows
+, holidays
+, numba
+, statsmodels
+, waitress
+, scikit-learn
+, pytestCheckHook
+, flaky
+, pytest-timeout
+, ujson
+, requests
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "gluonts";
+  version = "0.13.5";
+  format = "pyproject";
+
+  disable = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "awslabs";
+    repo = "gluonts";
+    rev = "v${version}";
+    hash = "sha256-wVrgGM39t+CQfolTE5gKZQQQqRPijdPNj5fbET2NeaU=";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    pandas
+    pydantic
+    tqdm
+    toolz
+    typing-extensions
+  ];
+
+  passthru.optional-dependencies = {
+    anomaly-evaluation = [
+      numba
+      scikit-learn
+    ];
+    arrow = [
+      pyarrow
+    ];
+    artificial-dataset = [
+      holidays
+    ];
+    cpflows = [
+      cpflows
+    ];
+    # [mxnet] extension is not supported, because mxnet is broken on numpy>=1.24:
+    # https://github.com/awslabs/gluonts/issues/2509
+    # mxnet = [
+    #   numpy
+    #   mxnet
+    # ];
+    Prophet = [
+      prophet
+    ];
+    # [R] extension is ommited for now, feel free to add it
+    pro = [
+      orjson
+    ];
+    shell = [
+      flask
+      waitress
+    ];
+    torch = [
+      torch
+      pytorch-lightning
+      protobuf
+      scipy
+    ];
+  };
+
+  preCheck = ''
+    # .gluonts is created in home directory, in build time default $HOME is not writable
+    export HOME=$(mktemp -d)
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    flaky
+    pytest-timeout
+    ujson
+    requests
+  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
+
+  disabledTestPaths = [
+    # touches internet
+    "test/ev/test_metrics_compared_to_previous_approach.py"
+
+    # [R] extension tests
+    "test/ext/r_forecast"
+
+    # [mxnet] extension tests
+    "test/mx"
+  ];
+
+  pythonImportsCheck = [ "gluonts" ];
+
+  meta = with lib; {
+    description = "Probabilistic time series modeling in Python";
+    homepage = "https://github.com/awslabs/gluonts";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ mbalatsko ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a06f46f9afb5..faaaa472351f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4446,6 +4446,8 @@ self: super: with self; {
 
   glom = callPackage ../development/python-modules/glom { };
 
+  gluonts = callPackage ../development/python-modules/gluonts { };
+
   glymur = callPackage ../development/python-modules/glymur { };
 
   gmpy2 = callPackage ../development/python-modules/gmpy2 { };
