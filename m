From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.diagrams: init at 0.12.0
Date: Thu, 28 May 2020 21:13:11 +0000
Message-ID: <89127.patch.f9c57ffd122b@nixpkgs.nixlore.dev>
In-Reply-To: <89127@nixpkgs.nixlore.dev>
References: <89127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89127/commits/f9c57ffd122bc16d39c2ea82bb23af091139408d
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/diagrams/default.nix       | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/diagrams/default.nix

diff --git a/pkgs/development/python-modules/diagrams/default.nix b/pkgs/development/python-modules/diagrams/default.nix
new file mode 100644
index 000000000000..944350063d2c
--- /dev/null
+++ b/pkgs/development/python-modules/diagrams/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, graphviz
+, jinja2
+, isPy27
+, python
+}:
+
+buildPythonPackage rec {
+  pname = "diagrams";
+  version = "0.12.0";
+
+  disabled = isPy27;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "8cfc6554c79c9dc2372f144a857819e0ef982082cb690b0ac22c255e5177ee4a";
+  };
+
+  postConfigure = ''
+    substituteInPlace setup.py \
+      --replace "'graphviz>=0.13.2,<0.14.0'" "'graphviz'"
+  '';
+
+  propagatedBuildInputs = [
+    graphviz
+    jinja2
+  ];
+
+  # add image resources to build
+  postInstall = ''
+    cp -r resources $out/${python.sitePackages}/
+  '';
+
+  # tests not included with PyPi Release
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Diagram as Code";
+    homepage = "https://diagrams.mingrammer.com";
+    license = licenses.mit;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b8d529fe23b4..4088ece660ff 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -642,6 +642,8 @@ in {
 
   dkimpy = callPackage ../development/python-modules/dkimpy { };
 
+  diagrams = callPackage ../development/python-modules/diagrams { };
+
   dictionaries = callPackage ../development/python-modules/dictionaries { };
 
   diff_cover = callPackage ../development/python-modules/diff_cover { };
