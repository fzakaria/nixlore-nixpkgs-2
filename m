From: "Dominik Schrempf" <dominik.schrempf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.chromaprint: init at 0.5
Date: Tue, 08 Mar 2022 14:19:12 +0000
Message-ID: <163331.patch.5fdbd4f30ab4@nixpkgs.nixlore.dev>
In-Reply-To: <163331@nixpkgs.nixlore.dev>
References: <163331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163331/commits/5fdbd4f30ab437899a28782b5f4d1f36f5e7d20a
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/chromaprint/default.nix    | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/chromaprint/default.nix

diff --git a/pkgs/development/python-modules/chromaprint/default.nix b/pkgs/development/python-modules/chromaprint/default.nix
new file mode 100644
index 000000000000..92a1bdf736ad
--- /dev/null
+++ b/pkgs/development/python-modules/chromaprint/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, fetchFromGitHub
+, python3
+}:
+
+let
+  pname = "chromaprint";
+  version = "0.5";
+in
+python3.pkgs.buildPythonPackage rec {
+  inherit pname;
+  inherit version;
+
+  src = python3.pkgs.fetchPypi {
+    inherit pname;
+    inherit version;
+    hash = "sha256-d4M+ieNQpIXcnEH1WyIWnTYZe3P+Y58W0uz1uYPwLQE=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [ m2r ];
+
+  meta = with lib; {
+    description = "Facilitate effortless color terminal output";
+    homepage = "https://pypi.org/project/${pname}/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ dschrempf ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1802cbb5691c..b93d5b9cf317 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1607,6 +1607,8 @@ in {
 
   chispa = callPackage ../development/python-modules/chispa { };
 
+  chromaprint = callPackage ../development/python-modules/chromaprint { };
+
   ci-info = callPackage ../development/python-modules/ci-info { };
 
   ci-py = callPackage ../development/python-modules/ci-py { };
