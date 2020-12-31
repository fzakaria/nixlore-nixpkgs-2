From: "Robert T. McGibbon" <rmcgibbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pysyncobj: init at 0.3.7
Date: Thu, 31 Dec 2020 04:38:12 +0000
Message-ID: <108019.patch.fc165165eb6e@nixpkgs.nixlore.dev>
In-Reply-To: <108019@nixpkgs.nixlore.dev>
References: <108019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108019/commits/fc165165eb6e16e70dbdf97fb1aa8bcae3a1b0e0
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysyncobj/default.nix      | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/pysyncobj/default.nix

diff --git a/pkgs/development/python-modules/pysyncobj/default.nix b/pkgs/development/python-modules/pysyncobj/default.nix
new file mode 100644
index 000000000000..c06f8ad069bd
--- /dev/null
+++ b/pkgs/development/python-modules/pysyncobj/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, cryptography
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "pysyncobj";
+  version = "0.3.7";
+
+  src = fetchFromGitHub {
+    owner = "bakwc";
+    repo = "PySyncObj";
+    rev = version;
+    sha256 = "0i7gjapaggkfvys4rgd4krpmh6mxwpzv30ngiwb6ddgp8jx0nzxk";
+  };
+
+  propagatedBuildInputs = [ cryptography ];
+  checkInputs = [ pytestCheckHook ];
+  pytestFlagsArray = [ "test_syncobj.py" ];
+
+  meta = with lib; {
+    description = "A library for replicating your python class between multiple servers, based on raft protocol";
+    homepage = "https://github.com/bakwc/PySyncObj";
+    license = licenses.mit;
+    maintainers = with maintainers; [ rmcgibbo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9f1c6192bba9..fceb59b8bf7c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4679,6 +4679,8 @@ in {
 
   pysbd = callPackage ../development/python-modules/pysbd { };
 
+  pysyncobj = callPackage ../development/python-modules/pysyncobj { };
+
   python-csxcad = callPackage ../development/python-modules/python-csxcad { };
 
   python-openems = callPackage ../development/python-modules/python-openems { };
