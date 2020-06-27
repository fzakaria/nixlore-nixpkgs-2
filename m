From: =?utf-8?q?Manuel_B=C3=A4renz?= <programming@manuelbaerenz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] WIP
Date: Sat, 27 Jun 2020 10:47:11 +0000
Message-ID: <91662.patch.31b1529ce085@nixpkgs.nixlore.dev>
In-Reply-To: <91662@nixpkgs.nixlore.dev>
References: <91662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91662/commits/31b1529ce085b8095b1f758ebc8728e09c09d98f
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gremlinpython/default.nix  | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/gremlinpython/default.nix

diff --git a/pkgs/development/python-modules/gremlinpython/default.nix b/pkgs/development/python-modules/gremlinpython/default.nix
new file mode 100644
index 000000000000..8b90b1e4dbef
--- /dev/null
+++ b/pkgs/development/python-modules/gremlinpython/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, lib, buildPythonPackage, fetchPypi, python, pythonOlder
+, pytestrunner, pyhamcrest
+, six, isodate, tornado, aenum
+}:
+
+buildPythonPackage rec {
+  pname = "gremlinpython";
+  version = "3.4.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "08pgs51wcrzy5bhakzc4bj9adzfyk2qydna7qk686rgj685shvs2";
+  };
+
+  # nativeBuildInputs = [ cython ];
+  # buildInputs = [ libev ];
+  propagatedBuildInputs = [ pytestrunner six isodate tornado aenum ];
+  #   ++ lib.optionals (pythonOlder "3.4") [ futures ];
+
+  checkInputs = [ pyhamcrest ];
+  doCheck = false; # Only builds tests with PyHamcrest < 2, but nixpkgs version is >= 2
+
+  meta = with lib; {
+    description = "Apache TinkerPop™ is a graph computing framework for both graph databases (OLTP) and graph analytic systems (OLAP). Gremlin is the graph traversal language of TinkerPop.";
+    homepage = "http://tinkerpop.apache.org/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ turion ];
+  };
+}
