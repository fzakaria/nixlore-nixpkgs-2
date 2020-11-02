From: "Evax Software" <contact@evax.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tsfresh: init at 0.17.0
Date: Mon, 02 Nov 2020 09:08:15 +0000
Message-ID: <102455.patch.93d2cd629b98@nixpkgs.nixlore.dev>
In-Reply-To: <102455@nixpkgs.nixlore.dev>
References: <102455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102455/commits/93d2cd629b989d7ef7ccfd084c4e992c0ed6e2df
X-GitHub-Login: evax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tsfresh/default.nix        | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/tsfresh/default.nix

diff --git a/pkgs/development/python-modules/tsfresh/default.nix b/pkgs/development/python-modules/tsfresh/default.nix
new file mode 100644
index 000000000000..be10138ce2af
--- /dev/null
+++ b/pkgs/development/python-modules/tsfresh/default.nix
@@ -0,0 +1,65 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchPypi
+, isPy27
+, pytestCheckHook
+, pytestcov
+, pytest_xdist
+, requests
+, numpy
+, pandas
+, scipy
+, statsmodels
+, patsy
+, scikitlearn
+, tqdm
+, dask
+, distributed
+}:
+
+buildPythonPackage rec {
+  pname = "tsfresh";
+  version = "0.17.0";
+  disabled = isPy27;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "f3db06063116c3cca6ef1ad30dcd50a0cc4a4d0688cc34cc8843d9bd400da969";
+  };
+
+  checkInputs = [
+    pytestCheckHook
+    pytestcov
+    pytest_xdist
+  ];
+
+  # Tries to access the network
+  pytestFlagsArray = [
+    "tests/"
+    "--ignore=tests/integrations"
+  ] ++  lib.optionals stdenv.isDarwin [
+      "--ignore=tests/units/utilities/test_distribution.py"
+  ];
+
+  propagatedBuildInputs = [
+    requests
+    numpy
+    pandas
+    scipy
+    statsmodels
+    patsy
+    scikitlearn
+    tqdm
+    dask
+    distributed
+  ];
+
+  meta = with lib; {
+    description = "Time Series Feature extraction based on scalable hypothesis tests";
+    homepage = "https://github.com/blue-yonder/tsfresh";
+    license = licenses.mit;
+    maintainers = with maintainers; [ evax ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 30802297181a..1ab4cf93d548 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7820,6 +7820,8 @@ in {
 
   trytond = callPackage ../development/python-modules/trytond { };
 
+  tsfresh = callPackage ../development/python-modules/tsfresh { };
+
   ttystatus = callPackage ../development/python-modules/ttystatus { };
 
   tunigo = callPackage ../development/python-modules/tunigo { };
