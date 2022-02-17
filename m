From: "Calvin Kim" <calvin@kcalvinalvin.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.compdb: init at 0.2.0
Date: Thu, 17 Feb 2022 18:27:55 +0000
Message-ID: <160492.patch.771332fa6104@nixpkgs.nixlore.dev>
In-Reply-To: <160492@nixpkgs.nixlore.dev>
References: <160492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160492/commits/771332fa61041c32baa4591fb8b967b2fbafbac1
X-GitHub-Login: kcalvinalvin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/compdb/default.nix         | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/compdb/default.nix

diff --git a/pkgs/development/python-modules/compdb/default.nix b/pkgs/development/python-modules/compdb/default.nix
new file mode 100644
index 000000000000..260974976b9d
--- /dev/null
+++ b/pkgs/development/python-modules/compdb/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "compdb";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "Sarcasm";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0ssq26hp7590zpygxmbyx5z0mqbcajbk94rwlipymj9qsam9s8wy";
+  };
+
+  checkInputs = [ pytestCheckHook ];
+  pythonImportsCheck = [ "compdb" ];
+
+  meta = with lib; {
+    description = "The compilation database Swiss army knife";
+    license = licenses.mit;
+    homepage = "https://github.com/Sarcasm/compdb";
+    maintainers = with maintainers; [ kcalvinalvin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f77b3f265a5f..c17f30419265 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1597,6 +1597,8 @@ in {
 
   CommonMark = callPackage ../development/python-modules/commonmark { };
 
+  compdb = callPackage ../development/python-modules/compdb { };
+
   compiledb = callPackage ../development/python-modules/compiledb { };
 
   concurrent-log-handler = callPackage ../development/python-modules/concurrent-log-handler { };
