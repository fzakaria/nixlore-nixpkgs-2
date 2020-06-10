From: "Moritz Schaefer" <mail@moritzs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.swifter: 0.304
Date: Wed, 10 Jun 2020 12:08:46 +0000
Message-ID: <90046.patch.8393a259bba2@nixpkgs.nixlore.dev>
In-Reply-To: <90046@nixpkgs.nixlore.dev>
References: <90046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90046/commits/8393a259bba2ccb7fcb5d313ca52b43e26efa063
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/swifter/default.nix        | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/swifter/default.nix

diff --git a/pkgs/development/python-modules/swifter/default.nix b/pkgs/development/python-modules/swifter/default.nix
new file mode 100644
index 000000000000..3a8ec758a51e
--- /dev/null
+++ b/pkgs/development/python-modules/swifter/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, buildPythonPackage, fetchPypi, pythonOlder, nose,
+  pandas, psutil, dask, tqdm, ipywidgets, numba, bleach, parso, distributed }:
+buildPythonPackage rec {
+  version = "0.304";
+  pname = "swifter";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "5fe99d18e8716e82bce5a76322437d180c25ef1e29f1e4c5d5dd007928a316e9";
+  };
+
+  checkInputs = [ nose ];
+  propagatedBuildInputs = [ pandas psutil dask tqdm ipywidgets numba bleach parso distributed ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "swifter" ];
+  checkPhase = ''
+    nosetests
+  '';
+
+  # Tests require extra dependencies
+  doCheck = true;
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/jmcarpenter2/swifter";
+    description = "A package which efficiently applies any function to a pandas dataframe or series in the fastest available manner";
+    license = licenses.mit;
+    maintainers = [ maintainers.moritzs ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0aa27ff933ea..a92a474e6436 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7418,6 +7418,8 @@ in {
 
   rxv     = callPackage ../development/python-modules/rxv     { };
 
+  swifter = callPackage ../development/python-modules/swifter { };
+
 });
 
 in fix' (extends overrides packages)
