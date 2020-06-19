From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] python3Packages.segments: init at 2.1.3
Date: Fri, 19 Jun 2020 07:41:49 +0000
Message-ID: <91083.patch.9977067a9aba@nixpkgs.nixlore.dev>
In-Reply-To: <91083@nixpkgs.nixlore.dev>
References: <91083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91083/commits/9977067a9abaa8e462c97a4826127b20c99c4a1a
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/segments/default.nix       | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/segments/default.nix

diff --git a/pkgs/development/python-modules/segments/default.nix b/pkgs/development/python-modules/segments/default.nix
new file mode 100644
index 000000000000..e99235ff1239
--- /dev/null
+++ b/pkgs/development/python-modules/segments/default.nix
@@ -0,0 +1,25 @@
+{ fetchPypi, buildPythonPackage, python3Packages, lib, isPy3k }:
+
+buildPythonPackage rec {
+  pname = "segments";
+  version = "2.1.3";
+  disabled = !isPy3k;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1bw5621aihgfz83623a22ihzs053m1m5wq5ivxa40i16i1gq897v";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    regex
+    csvw
+    clldutils
+  ];
+
+  meta = with lib; {
+    description = "Unicode Standard tokenization routines and orthography profile segmentation";
+    homepage = "https://github.com/cldf/segments";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1a13f62fc93a..fbd793f152fa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5788,6 +5788,8 @@ in {
 
   seabreeze = callPackage ../development/python-modules/seabreeze { };
 
+  segments = callPackage ../development/python-modules/segments { };
+
   selenium = callPackage ../development/python-modules/selenium { };
 
   serpy = callPackage ../development/python-modules/serpy { };
