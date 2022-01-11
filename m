From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.pkgs.sudospawner: init at 0.5.2
Date: Tue, 11 Jan 2022 16:28:57 +0000
Message-ID: <154598.patch.31ca77b5dea5@nixpkgs.nixlore.dev>
In-Reply-To: <154598@nixpkgs.nixlore.dev>
References: <154598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154598/commits/31ca77b5dea53ad085f7c1996ab43f4e44c73d75
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sudospawner/default.nix    | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/sudospawner/default.nix

diff --git a/pkgs/development/python-modules/sudospawner/default.nix b/pkgs/development/python-modules/sudospawner/default.nix
new file mode 100644
index 000000000000..e59af57d99fc
--- /dev/null
+++ b/pkgs/development/python-modules/sudospawner/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, jupyterhub
+, notebook
+, escapism
+}:
+
+buildPythonPackage rec {
+  pname = "sudospawner";
+  version = "0.5.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "5dbddd8164e05e4bb3a31eeb1a5baf5a5c6268f1cd14b3f063cde609b8bfbbe1";
+  };
+
+  propagatedBuildInputs = [
+    jupyterhub
+    escapism
+    notebook
+  ];
+
+  # tests require sudo
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Spawner for JupyterHub using sudo";
+    homepage = "https://jupyter.org";
+    license = licenses.bsd3;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.abbradar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c12668b8859b..7c9cdd40c83c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9407,6 +9407,8 @@ in {
 
   subzerod = callPackage ../development/python-modules/subzerod { };
 
+  sudospawner = callPackage ../development/python-modules/sudospawner { };
+
   suds-jurko = callPackage ../development/python-modules/suds-jurko { };
 
   sumo = callPackage ../development/python-modules/sumo { };
