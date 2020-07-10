From: "Tristan Helmich (omniIT)" <tristan.helmich@omniit.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pythonPackages.rstcheck: init at 3.3.1
Date: Fri, 10 Jul 2020 08:46:08 +0000
Message-ID: <92836.patch.99d7f5cc8551@nixpkgs.nixlore.dev>
In-Reply-To: <92836@nixpkgs.nixlore.dev>
References: <92836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92836/commits/99d7f5cc85514b5a6947691524e0e2f6cbd727fc
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rstcheck/default.nix       | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/rstcheck/default.nix

diff --git a/pkgs/development/python-modules/rstcheck/default.nix b/pkgs/development/python-modules/rstcheck/default.nix
new file mode 100644
index 000000000000..0da9c4a63a74
--- /dev/null
+++ b/pkgs/development/python-modules/rstcheck/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, buildPythonPackage, fetchPypi, docutils }:
+
+buildPythonPackage rec {
+  pname = "rstcheck";
+  version = "3.3.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "07vl2p16fw0jayfcn424ixfc3cyhj8pnm89b83h70hm5as9ggi4j";
+  };
+
+  propagatedBuildInputs = [ docutils ];
+
+  meta = with stdenv.lib; {
+    description = "Checks syntax of reStructuredText and code blocks nested within it";
+    homepage = "https://github.com/myint/rstcheck";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fadenb ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index be7a754d274b..3d51fad486a3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6475,6 +6475,8 @@ in {
   else
     callPackage ../development/python-modules/rsa/4_0.nix { };
 
+  rstcheck = callPackage ../development/python-modules/rstcheck { };
+
   squaremap = callPackage ../development/python-modules/squaremap { };
 
   ruamel_base = callPackage ../development/python-modules/ruamel_base { };
