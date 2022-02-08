From: "Daniel Wheeler" <daniel.wheeler2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.snakemake: init at 6.15.2
Date: Tue, 08 Feb 2022 20:53:51 +0000
Message-ID: <158709.patch.4c47762bf7d3@nixpkgs.nixlore.dev>
In-Reply-To: <158709@nixpkgs.nixlore.dev>
References: <158709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158709/commits/4c47762bf7d34ea4b4e79e65a9d14baa0238b0f1
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/snakemake/default.nix      | 76 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/python-modules/snakemake/default.nix

diff --git a/pkgs/development/python-modules/snakemake/default.nix b/pkgs/development/python-modules/snakemake/default.nix
new file mode 100644
index 000000000000..7ab14a2955d4
--- /dev/null
+++ b/pkgs/development/python-modules/snakemake/default.nix
@@ -0,0 +1,76 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, appdirs
+, configargparse
+, connection-pool
+, datrie
+, filelock
+, GitPython
+, jsonschema
+, nbformat
+, psutil
+, pulp
+, pyyaml
+, ratelimiter
+, smart-open
+, stopit
+, tabulate
+, toposort
+, wrapt
+, pandas
+, pytestCheckHook
+, requests-mock
+}:
+
+buildPythonPackage rec {
+  pname = "snakemake";
+  version = "6.15.2";
+
+  src = fetchFromGitHub {
+    owner = "snakemake";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1s56gv5bzf0y5dfzr4mh5m6b7nxqvbawnbw5h01pa9gfd7ppjrdr";
+  };
+
+  propagatedBuildInputs = [
+    appdirs
+    configargparse
+    connection-pool
+    datrie
+    filelock
+    GitPython
+    jsonschema
+    nbformat
+    psutil
+    pulp
+    pyyaml
+    ratelimiter
+    smart-open
+    stopit
+    tabulate
+    toposort
+    wrapt
+  ];
+
+  checkInputs = [
+    pandas
+    pytestCheckHook
+    requests-mock
+  ];
+
+  disabledTestPaths = [
+    "tests/test_tes.py"
+    "tests/test_tibanna.py"
+  ];
+
+  pythonImportsCheck = [ "snakemake" ];
+
+  meta = with lib; {
+    homepage = "https://snakemake.readthedocs.io/";
+    description = "The Snakemake workflow management system is a tool to create reproducible and scalable data analyses.";
+    license = licenses.mit;
+    maintainers = with maintainers; [ wd15 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b6ef2ecfb83e..106c75e19f94 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9161,6 +9161,8 @@ in {
 
   snakebite = callPackage ../development/python-modules/snakebite { };
 
+  snakemake = callPackage ../development/python-modules/snakemake { };
+
   snakeviz = callPackage ../development/python-modules/snakeviz { };
 
   snapcast = callPackage ../development/python-modules/snapcast { };
