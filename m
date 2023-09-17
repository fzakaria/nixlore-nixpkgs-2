From: "Maksym Balatsko" <maksym.balatsko-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cpflows: init at 0.1.0
Date: Sun, 17 Sep 2023 13:46:08 +0000
Message-ID: <255682.patch.efe2662713f1@nixpkgs.nixlore.dev>
In-Reply-To: <255682@nixpkgs.nixlore.dev>
References: <255682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255682/commits/efe2662713f1b5c2c7450f72d037d1af863e23d8
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cpflows/default.nix        | 90 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 92 insertions(+)
 create mode 100644 pkgs/development/python-modules/cpflows/default.nix

diff --git a/pkgs/development/python-modules/cpflows/default.nix b/pkgs/development/python-modules/cpflows/default.nix
new file mode 100644
index 000000000000..3e09286afa62
--- /dev/null
+++ b/pkgs/development/python-modules/cpflows/default.nix
@@ -0,0 +1,90 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, cycler
+, future
+, h5py
+, kiwisolver
+, matplotlib
+, numpy
+, pandas
+, pyparsing
+, python-dateutil
+, pytz
+, scikit-learn
+, scipy
+, seaborn
+, six
+, torch
+, torchvision
+, tqdm
+, unittestCheckHook
+, pythonOlder
+, pythonRelaxDepsHook
+}:
+
+buildPythonPackage rec {
+  pname = "cpflows";
+  version = "0.1.0";
+  format = "setuptools";
+
+  disable = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "lostella";
+    repo = "CP-Flow";
+    rev = "96307119fe734c3226b0f685ddaf10f0004fb177"; # gluonts-dependency branch head
+    hash = "sha256-VtDDjpOv85GbBqv0wyyw4A4XOV+8aoLz8XGM0IB2Fec=";
+  };
+
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
+
+  pythonRelaxDeps = [
+    "cycler"
+    "future"
+    "kiwisolver"
+    "pyparsing"
+    "pytz"
+    "seaborn"
+    "six"
+  ];
+
+  pythonRemoveDeps = [
+    "backports.functools-lru-cache"
+    "subprocess32"
+  ];
+
+  propagatedBuildInputs = [
+    cycler
+    future
+    h5py
+    kiwisolver
+    matplotlib
+    numpy
+    pandas
+    pyparsing
+    python-dateutil
+    pytz
+    scikit-learn
+    scipy
+    seaborn
+    torch
+    torchvision
+    tqdm
+  ];
+
+  nativeCheckInputs = [
+    unittestCheckHook
+  ];
+
+  pythonImportsCheck = [ "cpflows" ];
+
+  meta = with lib; {
+    description = "Convex potential flows";
+    homepage = "https://github.com/lostella/CP-Flow";
+    license = licenses.mit;
+    maintainers = with maintainers; [ mbalatsko ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 15a797492dbe..a06f46f9afb5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2299,6 +2299,8 @@ self: super: with self; {
 
   coveralls = callPackage ../development/python-modules/coveralls { };
 
+  cpflows = callPackage ../development/python-modules/cpflows { };
+
   cppe = callPackage ../development/python-modules/cppe {
     inherit (pkgs) cppe;
   };
