From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydot_ng: remove
Date: Wed, 07 Oct 2020 20:06:49 +0000
Message-ID: <99977.patch.feeb6d783cd8@nixpkgs.nixlore.dev>
In-Reply-To: <99977@nixpkgs.nixlore.dev>
References: <99977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99977/commits/feeb6d783cd81bba1ac6f15def4b8d7ff15ec1cb
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- deprecated in favour of `pydot`
---
 .../python-modules/pydot_ng/default.nix       | 36 -------------------
 pkgs/top-level/python-packages.nix            |  2 --
 2 files changed, 38 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pydot_ng/default.nix

diff --git a/pkgs/development/python-modules/pydot_ng/default.nix b/pkgs/development/python-modules/pydot_ng/default.nix
deleted file mode 100644
index d48ddaccd585..000000000000
--- a/pkgs/development/python-modules/pydot_ng/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi, isPy27
-, graphviz
-, mock
-, pyparsing
-, pytest
-, unittest2
-}:
-
-buildPythonPackage rec {
-  pname = "pydot_ng";
-  version = "2.0.0";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "8c8073b97aa7030c28118961e2c6c92f046e4cb57aeba7df87146f7baa6530c5";
-  };
-
-  propagatedBuildInputs = [ graphviz pyparsing ];
-
-  checkInputs = [
-    graphviz
-    mock
-    pytest
-  ] ++ lib.optionals isPy27 [ unittest2];
-
-  checkPhase = ''
-    pytest
-  '';
-
-  meta = with lib; {
-    homepage = "https://pypi.python.org/pypi/pydot-ng";
-    description = "Python 3-compatible update of pydot, a Python interface to Graphviz's Dot";
-    license = licenses.mit;
-    maintainers = with maintainers; [ bcdarwin jonringer ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4928fdd7c16e..476ef9779b88 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4895,8 +4895,6 @@ in {
 
   pydot = callPackage ../development/python-modules/pydot { inherit (pkgs) graphviz; };
 
-  pydot_ng = callPackage ../development/python-modules/pydot_ng { graphviz = pkgs.graphviz; };
-
   pydotplus = callPackage ../development/python-modules/pydotplus { };
 
   pydrive = callPackage ../development/python-modules/pydrive { };
