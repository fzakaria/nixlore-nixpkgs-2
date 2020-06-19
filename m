From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] python3Packages.csvw: init at 1.7.0
Date: Fri, 19 Jun 2020 07:41:47 +0000
Message-ID: <91083.patch.9fd72d0ffdc4@nixpkgs.nixlore.dev>
In-Reply-To: <91083@nixpkgs.nixlore.dev>
References: <91083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91083/commits/9fd72d0ffdc458af30be033d73f654d26ff105ab
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/csvw/default.nix           | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/csvw/default.nix

diff --git a/pkgs/development/python-modules/csvw/default.nix b/pkgs/development/python-modules/csvw/default.nix
new file mode 100644
index 000000000000..aae7b2e73d7a
--- /dev/null
+++ b/pkgs/development/python-modules/csvw/default.nix
@@ -0,0 +1,29 @@
+{ fetchFromGitHub, buildPythonPackage, python3Packages, lib, isPy3k }:
+
+buildPythonPackage rec {
+  pname = "csvw";
+  version = "1.7.0";
+  disabled = !isPy3k;
+
+  src = fetchFromGitHub {
+    owner = "cldf";
+    repo = "csvw";
+    rev = "v${version}";
+    sha256 = "0a6h9cakxhd6i32l83qvqn3vdzlv0x0vjmv8dqwlfawjdrqs7qm9";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    attrs
+    isodate
+    dateutil
+    rfc3986
+    uritemplate
+  ];
+
+  meta = with lib; {
+    description = "CSV on the Web";
+    homepage = "https://github.com/cldf/csvw";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1ea7ee183549..b9cacc352582 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -608,6 +608,8 @@ in {
 
   crc32c = callPackage ../development/python-modules/crc32c { };
 
+  csvw = callPackage ../development/python-modules/csvw { };
+
   curio = callPackage ../development/python-modules/curio { };
 
   dendropy = callPackage ../development/python-modules/dendropy { };
