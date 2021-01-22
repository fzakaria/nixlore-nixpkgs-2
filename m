From: "cemg" <gurescicem@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.rstcheck: init at 3.3.1
Date: Fri, 22 Jan 2021 23:59:20 +0000
Message-ID: <110553.patch.627314541dee@nixpkgs.nixlore.dev>
In-Reply-To: <110553@nixpkgs.nixlore.dev>
References: <110553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110553/commits/627314541deefd20f2615813152a67a97167670b
X-GitHub-Login: dyrnade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  1 +
 .../python-modules/rstcheck/default.nix       | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 3 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/rstcheck/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 11162af66d8c..b736d6607ed2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10484,4 +10484,5 @@
     github = "zupo";
     githubId = 311580;
   };
+
 }
diff --git a/pkgs/development/python-modules/rstcheck/default.nix b/pkgs/development/python-modules/rstcheck/default.nix
new file mode 100644
index 000000000000..f01f3247af45
--- /dev/null
+++ b/pkgs/development/python-modules/rstcheck/default.nix
@@ -0,0 +1,26 @@
+{ lib, buildPythonPackage, fetchPypi, docutils, isPy27 }:
+
+buildPythonPackage rec {
+  pname = "rstcheck";
+  version = "3.3.1";
+  disabled = isPy27;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "07vl2p16fw0jayfcn424ixfc3cyhj8pnm89b83h70hm5as9ggi4j";
+  };
+
+  propagatedBuildInputs = [ docutils ];
+
+  # project has no tests
+  doCheck = true;
+
+  pythonImportsCheck = [ "rstcheck" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/myint/rstcheck";
+    description = "Checks syntax of reStructuredText and code blocks nested within it";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ cemguresci ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 84c11b5cd0f1..166d7d03edc5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6794,6 +6794,10 @@ in {
   else
     callPackage ../development/python-modules/rsa/4_0.nix { };
 
+  rstcheck = callPackage ../development/python-modules/rstcheck {
+    inherit (pkgs) docutils;
+  };
+
   rtmidi-python = callPackage ../development/python-modules/rtmidi-python { };
 
   Rtree = callPackage ../development/python-modules/Rtree { inherit (pkgs) libspatialindex; };
