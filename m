From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cvss: init at 0.24.2
Date: Tue, 25 Oct 2022 14:26:47 +0000
Message-ID: <197744.patch.75f575989d57@nixpkgs.nixlore.dev>
In-Reply-To: <197744@nixpkgs.nixlore.dev>
References: <197744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197744/commits/75f575989d5708a05b34bfc6de27411f79428b63
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cvss/default.nix           | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/cvss/default.nix

diff --git a/pkgs/development/python-modules/cvss/default.nix b/pkgs/development/python-modules/cvss/default.nix
new file mode 100644
index 000000000000..cf683982c21d
--- /dev/null
+++ b/pkgs/development/python-modules/cvss/default.nix
@@ -0,0 +1,27 @@
+{ buildPythonPackage
+, fetchPypi
+, jsonschema
+, lib
+}:
+
+buildPythonPackage rec {
+  pname = "cvss";
+  version = "2.5";
+
+  src = fetchPypi {
+    inherit version pname;
+    sha256 = "sha256-Y/ZIz/smR0mM8oZGpwBP4PSIcsm6fYZTvr1xBAn4ug4=";
+  };
+
+  propagatedBuildInputs = [
+    jsonschema
+  ];
+
+  meta = with lib; {
+    description = "CVSS2/3 library with interactive calculator for Python 2 and Python 3";
+    homepage = "https://github.com/skontar/cvss";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.raboof ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 94e7c6781ab9..2944c20aa067 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2066,6 +2066,8 @@ self: super: with self; {
 
   cvelib = callPackage ../development/python-modules/cvelib { };
 
+  cvss = callPackage ../development/python-modules/cvss { };
+
   cvxopt = callPackage ../development/python-modules/cvxopt { };
 
   cvxpy = callPackage ../development/python-modules/cvxpy { };
