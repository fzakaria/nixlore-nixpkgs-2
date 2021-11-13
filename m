From: "Spencer Baugh" <sbaugh@catern.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.nixdeps: init at 1.0.0
Date: Sat, 13 Nov 2021 22:35:41 +0000
Message-ID: <145809.patch.2ee617d07045@nixpkgs.nixlore.dev>
In-Reply-To: <145809@nixpkgs.nixlore.dev>
References: <145809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145809/commits/2ee617d07045426c07122978a421bd461e828c44
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nixdeps/default.nix        | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/nixdeps/default.nix

diff --git a/pkgs/development/python-modules/nixdeps/default.nix b/pkgs/development/python-modules/nixdeps/default.nix
new file mode 100644
index 000000000000..028cf7f780d3
--- /dev/null
+++ b/pkgs/development/python-modules/nixdeps/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, isPy27
+}:
+
+buildPythonPackage rec {
+  pname = "nixdeps";
+  version = "1.0.0";
+  disabled = isPy27;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0rjwjz3qzifp6kh11p7whgs4dm44d07n28phw03gwfisqi4k2h43";
+  };
+
+  pythonImportsCheck = [ "nixdeps.setuptools" ];
+  propagatedBuildInputs = [ setuptools ];
+
+  meta = with lib; {
+    description = "A setuptools entrypoint to store dependencies on Nix packages at build-time";
+    homepage = "https://github.com/catern/rsyscall/tree/master/nixdeps";
+    license = licenses.mit;
+    maintainers = with maintainers; [ catern ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6c944f7af227..a082328164a0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5108,6 +5108,8 @@ in {
     inherit (pkgs) nix;
   };
 
+  nixdeps = callPackage ../development/python-modules/nixdeps { };
+
   nixpkgs = callPackage ../development/python-modules/nixpkgs { };
 
   nixpkgs-pytools = callPackage ../development/python-modules/nixpkgs-pytools { };
