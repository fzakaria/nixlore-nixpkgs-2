From: "Alex Biehl" <alex.biehl@target.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dask-yarn: init at 0.8.1
Date: Mon, 22 Jun 2020 06:35:20 +0000
Message-ID: <91267.patch.124e2062c591@nixpkgs.nixlore.dev>
In-Reply-To: <91267@nixpkgs.nixlore.dev>
References: <91267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91267/commits/124e2062c59140cefc57ab45bdd06779fea250fb
X-GitHub-Login: alexbiehl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dask-yarn/default.nix      | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/dask-yarn/default.nix

diff --git a/pkgs/development/python-modules/dask-yarn/default.nix b/pkgs/development/python-modules/dask-yarn/default.nix
new file mode 100644
index 000000000000..4eb0f890e234
--- /dev/null
+++ b/pkgs/development/python-modules/dask-yarn/default.nix
@@ -0,0 +1,29 @@
+{ buildPythonPackage
+, dask
+, distributed
+, fetchPypi
+, grpcio
+, grpcio-tools
+, pytest
+, skein
+, stdenv
+}:
+
+buildPythonPackage rec {
+  version = "0.8.1";
+  pname = "dask-yarn";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1vdlzk3sgi77hpfl3k89ln6qk2m6zqb8hdfcrgw08q6awb97rfj4";
+  };
+
+  propagatedBuildInputs = [ dask distributed grpcio grpcio-tools skein ];
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/dask/dask-yarn";
+    description = "Deploy dask on YARN clusters";
+    license = licenses.bsd3;
+    maintainers = [ maintainers.alexbiehl ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4d4a3ad052bf..f394703766f9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2623,6 +2623,8 @@ in {
 
   dask-xgboost = callPackage ../development/python-modules/dask-xgboost { };
 
+  dask-yarn = callPackage ../development/python-modules/dask-yarn { };
+
   datrie = callPackage ../development/python-modules/datrie { };
 
   heapdict = callPackage ../development/python-modules/heapdict { };
