From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] python3Packages.clldutils: init at 3.5.1
Date: Fri, 19 Jun 2020 07:41:48 +0000
Message-ID: <91083.patch.8f1cd9ae068e@nixpkgs.nixlore.dev>
In-Reply-To: <91083@nixpkgs.nixlore.dev>
References: <91083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91083/commits/8f1cd9ae068ec21085aec04be366e06edb04cfb9
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clldutils/default.nix      | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/clldutils/default.nix

diff --git a/pkgs/development/python-modules/clldutils/default.nix b/pkgs/development/python-modules/clldutils/default.nix
new file mode 100644
index 000000000000..a8699339c269
--- /dev/null
+++ b/pkgs/development/python-modules/clldutils/default.nix
@@ -0,0 +1,29 @@
+{ fetchFromGitHub, buildPythonPackage, python3Packages, lib, isPy3k }:
+
+buildPythonPackage rec {
+  pname = "clldutils";
+  version = "3.5.1";
+  disabled = !isPy3k;
+
+  src = fetchFromGitHub {
+    owner = "clld";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0sq4ii2faba8xgc88kc8mg0rlwnr8kfzsc49s1ki3nnqjdwzfnr6";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    dateutil
+    tabulate
+    colorlog
+    attrs
+    csvw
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
index b9cacc352582..1a13f62fc93a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -588,6 +588,8 @@ in {
 
   clickclick = callPackage ../development/python-modules/clickclick { };
 
+  clldutils = callPackage ../development/python-modules/clldutils { };
+
   clustershell = callPackage ../development/python-modules/clustershell { };
 
   cnvkit = callPackage ../development/python-modules/cnvkit { };
