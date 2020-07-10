From: "Tristan Helmich (omniIT)" <tristan.helmich@omniit.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pythonPackages.collective_checkdocs: init at 0.2
Date: Fri, 10 Jul 2020 08:46:07 +0000
Message-ID: <92836.patch.4a95084fa884@nixpkgs.nixlore.dev>
In-Reply-To: <92836@nixpkgs.nixlore.dev>
References: <92836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92836/commits/4a95084fa88456c21204bd96447f445dc95f21cd
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../collective_checkdocs/default.nix          | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/collective_checkdocs/default.nix

diff --git a/pkgs/development/python-modules/collective_checkdocs/default.nix b/pkgs/development/python-modules/collective_checkdocs/default.nix
new file mode 100644
index 000000000000..110bb90bcfc6
--- /dev/null
+++ b/pkgs/development/python-modules/collective_checkdocs/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, buildPythonPackage, fetchPypi, docutils }:
+
+buildPythonPackage rec {
+  pname = "collective.checkdocs";
+  version = "0.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0vp4amk5cj1x244mxfhxphvb6zqdj61c281qfmrbq92jghjjhlrs";
+    extension = "zip";
+  };
+
+  propagatedBuildInputs = [ docutils ];
+
+  meta = with stdenv.lib; {
+    description = "Distutils command to view and validate restructured text in package's long_description";
+    homepage = "https://github.com/collective/collective.checkdocs";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ fadenb ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 39249a99acba..be7a754d274b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2128,6 +2128,8 @@ in {
 
   citeproc-py = callPackage ../development/python-modules/citeproc-py { };
 
+  collective_checkdocs = callPackage ../development/python-modules/collective_checkdocs { };
+
   colorcet = callPackage ../development/python-modules/colorcet { };
 
   coloredlogs = callPackage ../development/python-modules/coloredlogs { };
