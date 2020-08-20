From: "kolam" <kolam@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eddy: init at 2020/04/16
Date: Thu, 20 Aug 2020 12:51:33 +0000
Message-ID: <95857.patch.868686b79aa2@nixpkgs.nixlore.dev>
In-Reply-To: <95857@nixpkgs.nixlore.dev>
References: <95857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95857/commits/868686b79aa2b4aeeac89206df7d3bd7dc3bb904
X-GitHub-Login: koslambrou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/eddy/default.nix | 42 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/applications/graphics/eddy/default.nix

diff --git a/pkgs/applications/graphics/eddy/default.nix b/pkgs/applications/graphics/eddy/default.nix
new file mode 100644
index 000000000000..2f837e32b500
--- /dev/null
+++ b/pkgs/applications/graphics/eddy/default.nix
@@ -0,0 +1,42 @@
+{ python37Packages
+, fetchFromGitHub
+, lib
+, jre
+, qt5
+}:
+
+python37Packages.buildPythonApplication rec {
+  pname = "eddy";
+  version = "2020-04-16";
+
+  src = fetchFromGitHub {
+    owner = "obdasystems";
+    repo = "${pname}";
+    rev = "4514b72ea21d910af8102b5a3c17ffff32b5fa6e";
+    sha256 = "sha256:18hwdg70y2id4s9i46ypvnihzldkn9awz6wxf0c59q5jxjqrs1ca";
+  };
+
+  propagatedBuildInputs = [
+    qt5.full
+    python37Packages.setuptools
+    python37Packages.rfc3987
+    python37Packages.JPype1
+    python37Packages.pyqt5
+  ];
+
+  doCheck = false;
+
+  HOME = "/tmp";
+
+  preFixup = ''
+    wrapProgram $out/bin/eddy --prefix JAVA_HOME ":" ${jre};
+  '';
+
+  meta = with lib; {
+    homepage = "http://www.obdasystems.com/eddy";
+    description = "Graphical editor for the specification and visualization of Graphol ontologies";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.koslambrou ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e9e6234e92f3..466f0a24ef7e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1828,6 +1828,8 @@ in
 
   edac-utils = callPackage ../os-specific/linux/edac-utils { };
 
+  eddy = callPackage ../applications/graphics/eddy { };
+
   eggdrop = callPackage ../tools/networking/eggdrop { };
 
   eksctl = callPackage ../tools/admin/eksctl { };
