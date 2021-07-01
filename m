From: "Daniel Barter" <danielbarter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mip: init at 1.13.0
Date: Thu, 01 Jul 2021 16:18:01 +0000
Message-ID: <128896.patch.6f0091d90e27@nixpkgs.nixlore.dev>
In-Reply-To: <128896@nixpkgs.nixlore.dev>
References: <128896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128896/commits/6f0091d90e27bb734078d17a676d2a48d0fab12a
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mip/default.nix            | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/mip/default.nix

diff --git a/pkgs/development/python-modules/mip/default.nix b/pkgs/development/python-modules/mip/default.nix
new file mode 100644
index 000000000000..ccbda03e51d8
--- /dev/null
+++ b/pkgs/development/python-modules/mip/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, setuptools_scm
+, cffi
+}:
+
+buildPythonPackage rec {
+  pname = "mip";
+  version = "1.13.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0ynczcabpxqwg797wscw1gck4wg574wc2zyp77qsas8jv7xb6b5j";
+  };
+
+  buildInputs = [ setuptools_scm cffi ];
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/coin-or/python-mip";
+    description = "MIP is a collection of tools for Mixed-Integer Linear programs.";
+    maintainers = with maintainers; [ danielbarter ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d166332109a0..af749603b618 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4454,6 +4454,8 @@ in {
 
   miniupnpc = callPackage ../development/python-modules/miniupnpc { };
 
+  mip = callPackage ../development/python-modules/mip { };
+
   misaka = callPackage ../development/python-modules/misaka { };
 
   mistletoe = callPackage ../development/python-modules/mistletoe { };
