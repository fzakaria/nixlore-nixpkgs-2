From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python2Packages.ruamel-base: reinit at 1.0.0 and disable imports check
Date: Mon, 22 Nov 2021 22:03:56 +0000
Message-ID: <147055.patch.a6bbf20d71cd@nixpkgs.nixlore.dev>
In-Reply-To: <147055@nixpkgs.nixlore.dev>
References: <147055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147055/commits/a6bbf20d71cd07df35a7759d693d5394b8ee4928
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ruamel-base/2.nix          | 25 +++++++++++++++++++
 pkgs/top-level/python2-packages.nix           |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/ruamel-base/2.nix

diff --git a/pkgs/development/python-modules/ruamel-base/2.nix b/pkgs/development/python-modules/ruamel-base/2.nix
new file mode 100644
index 000000000000..0a235272af29
--- /dev/null
+++ b/pkgs/development/python-modules/ruamel-base/2.nix
@@ -0,0 +1,25 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "ruamel-base";
+  version = "1.0.0";
+
+  src = fetchPypi {
+    pname = "ruamel.base";
+    inherit version;
+    sha256 = "1wswxrn4givsm917mfl39rafgadimf1sldpbjdjws00g1wx36hf0";
+  };
+
+  # no tests
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Common routines for ruamel packages";
+    homepage = "https://sourceforge.net/projects/ruamel-base/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index 140bb68f68cd..b84c8fd1a9cb 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -539,6 +539,8 @@ with self; with super; {
 
   robotframework-ride = callPackage ../development/python-modules/robotframework-ride { };
 
+  ruamel-base = callPackage ../development/python-modules/ruamel-base/2.nix { };
+
   ruamel-ordereddict = callPackage ../development/python-modules/ruamel-ordereddict { };
 
   ruamel-yaml = callPackage ../development/python-modules/ruamel-yaml/0.16.nix { };
