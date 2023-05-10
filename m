From: "Nathan Viets" <nathan.g.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] added contextvars for shiny
Date: Wed, 10 May 2023 02:34:56 +0000
Message-ID: <230987.patch.6d1b88b4d933@nixpkgs.nixlore.dev>
In-Reply-To: <230987@nixpkgs.nixlore.dev>
References: <230987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230987/commits/6d1b88b4d933c691c471ea06b8fffb0fa94bc076
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/contextvars/default.nix    | 59 +++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/contextvars/default.nix

diff --git a/pkgs/development/python-modules/contextvars/default.nix b/pkgs/development/python-modules/contextvars/default.nix
new file mode 100644
index 000000000000..656780a76a39
--- /dev/null
+++ b/pkgs/development/python-modules/contextvars/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchFromGitHub
+, python
+, pythonOlder
+, setuptools
+, immutables
+# Test inputs
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "contextvars";
+  version = "2.4";
+  format = "setuptools";
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "MagicStack";
+    repo = "contextvars";
+    rev = "v${version}";
+    hash = "sha256-66VgtTYf4e3+nnH3Xala5+ujIFoSxRWch7azXyLWinM=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    immutables
+  ];
+
+  nativeCheckInputs = [
+    pytest
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    pytest tests/
+    runHook postCheck
+  '';
+
+  doCheck = true;
+
+  disabledTests = [
+    "test_coro_hybrid_context"
+  ];
+
+  pythonImportsCheck = [ "contextvars" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/MagicStack/contextvars";
+    description = "This package implements a backport of Python 3.7 contextvars module";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ nviets ];
+    platforms = platforms.unix;
+  };
+}
