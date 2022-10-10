From: =?utf-8?q?Elizabeth_Pa=C5=BA?= <me@ehllie.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] python3Packages.hnswlib: init at 0.6.2
Date: Mon, 10 Oct 2022 19:43:39 +0000
Message-ID: <195402.patch.35eda95690eb@nixpkgs.nixlore.dev>
In-Reply-To: <195402@nixpkgs.nixlore.dev>
References: <195402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195402/commits/35eda95690ebb5dbba94406ef5e4c8eed0fd1eb7
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hnswlib/default.nix        | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/hnswlib/default.nix

diff --git a/pkgs/development/python-modules/hnswlib/default.nix b/pkgs/development/python-modules/hnswlib/default.nix
new file mode 100644
index 000000000000..eb525b6e0665
--- /dev/null
+++ b/pkgs/development/python-modules/hnswlib/default.nix
@@ -0,0 +1,28 @@
+{ buildPythonPackage
+, fetchFromGitHub
+, unittestCheckHook
+, lib
+, numpy
+}: buildPythonPackage rec {
+  pname = "hnswlib";
+  version = "0.6.2";
+  src = fetchFromGitHub {
+    owner = "nmslib";
+    repo = pname;
+    rev = "v${version}";
+    hash = "";
+  };
+
+  propagatedBuildInputs = [ numpy ];
+
+  checkInputs = [ unittestCheckHook ];
+
+  unittestFlags = [ "--start-directory" "python_bindings/tests" "--pattern" "*_test*.py" ];
+
+  meta = with lib; {
+    description = "Header-only C++/python library for fast approximate nearest neighbors";
+    homepage = "https://github.com/nmslib/hnswlib";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ehllie ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b3b287ced35f..9dc15c7b886e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4307,6 +4307,8 @@ in {
 
   hmmlearn = callPackage ../development/python-modules/hmmlearn { };
 
+  hnswlib = callPackage ../development/python-modules/hnswlib { };
+
   hocr-tools = callPackage ../development/python-modules/hocr-tools { };
 
   hole = callPackage ../development/python-modules/hole { };
