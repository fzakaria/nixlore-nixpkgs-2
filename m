From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/32] picklescan
Date: Sat, 14 Oct 2023 00:13:41 +0000
Message-ID: <260968.patch.a796c1199ecc@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/a796c1199ecc1de474321719b6f4fc7c311bb81d
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/picklescan/default.nix     | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/picklescan/default.nix

diff --git a/pkgs/development/python-modules/picklescan/default.nix b/pkgs/development/python-modules/picklescan/default.nix
new file mode 100644
index 000000000000..089d80afb476
--- /dev/null
+++ b/pkgs/development/python-modules/picklescan/default.nix
@@ -0,0 +1,28 @@
+{ buildPythonPackage
+, fetchPypi
+, setuptools
+, isPy27
+}:
+
+buildPythonPackage rec {
+  pname = "picklescan";
+  version = "0.0.7";
+  disabled = isPy27;
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-5HFpf+VPVIL/IvGDpOP9q0pdleNshiSW3QffX8qJVAk=";
+  };
+
+  propagatedBuildInputs = [
+    setuptools
+  ];
+
+  doCheck = false;
+
+  meta = {
+    description = "Security scanner detecting Python Pickle files performing suspicious actions";
+    homepage = "https://github.com/mmaitre314/picklescan";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1d10cea8df47..38f5eddd307b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9067,6 +9067,8 @@ self: super: with self; {
 
   pickleshare = callPackage ../development/python-modules/pickleshare { };
 
+  picklescan = callPackage ../development/python-modules/picklescan { };
+
   picobox = callPackage ../development/python-modules/picobox { };
 
   picos = callPackage ../development/python-modules/picos { };
