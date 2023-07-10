From: "David Arnold" <david.arnold@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.barcodenumber: init at 0.5.0
Date: Mon, 10 Jul 2023 03:27:28 +0000
Message-ID: <242577.patch.12d03eed2a43@nixpkgs.nixlore.dev>
In-Reply-To: <242577@nixpkgs.nixlore.dev>
References: <242577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242577/commits/12d03eed2a43cf2e19ce85b58bba4b4b60490e94
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/barcodenumber/default.nix  | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/barcodenumber/default.nix

diff --git a/pkgs/development/python-modules/barcodenumber/default.nix b/pkgs/development/python-modules/barcodenumber/default.nix
new file mode 100644
index 000000000000..f92fa24ef942
--- /dev/null
+++ b/pkgs/development/python-modules/barcodenumber/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, python-stdnum
+}:
+buildPythonPackage rec {
+  pname = "barcodenumber";
+  version = "0.5.0";
+  format = "wheel";
+
+  # Bitbucket repo is no longer public or does no longer exist
+  src = fetchPypi {
+    inherit pname version format;
+    dist = "py3";
+    python = "py3";
+    hash = "sha256-VZfHLwSF9aDoy5L1x4O2mu8/f2ijYKgyjCrQ1KKY5Ho=";
+  };
+
+  propagatedBuildInputs = [
+    python-stdnum
+  ];
+
+  pythonImportsCheck = [ "barcodenumber" ];
+
+  meta = with lib; {
+    description = "Python module to validate product codes";
+    homepage = "https://pypi.org/project/barcodenumber/";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ blaggacao ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 98fc8165e010..47ccc7e20d0f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1219,6 +1219,8 @@ self: super: with self; {
     inherit (pkgs.ocaml-ng.ocamlPackages) bap;
   };
 
+  barcodenumber = callPackage ../development/python-modules/barcodenumber { };
+
   baron = callPackage ../development/python-modules/baron { };
 
   base36 = callPackage ../development/python-modules/base36 { };
