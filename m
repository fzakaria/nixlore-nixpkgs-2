From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] auditwheel: move to tools/package-mangement/
Date: Tue, 11 May 2021 17:07:16 +0000
Message-ID: <122607.patch.40f4afaf3fdd@nixpkgs.nixlore.dev>
In-Reply-To: <122607@nixpkgs.nixlore.dev>
References: <122607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122607/commits/40f4afaf3fddb03a1225b0c9c83f9ff669bcfe4b
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/auditwheel/default.nix     | 53 -------------------
 .../package-management/auditwheel/default.nix | 53 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 -
 4 files changed, 55 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/development/python-modules/auditwheel/default.nix
 create mode 100644 pkgs/tools/package-management/auditwheel/default.nix

diff --git a/pkgs/development/python-modules/auditwheel/default.nix b/pkgs/development/python-modules/auditwheel/default.nix
deleted file mode 100644
index dfdcb381ed2c..000000000000
--- a/pkgs/development/python-modules/auditwheel/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, patchelf
-, pbr
-, pretend
-, pyelftools
-, pytestCheckHook
-, pythonAtLeast
-}:
-
-buildPythonPackage rec {
-  pname = "auditwheel";
-  version = "4.0.0";
-
-  disabled = ! pythonAtLeast "3.6";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "03a079fe273f42336acdb5953ff5ce7578f93ca6a832b16c835fe337a1e2bd4a";
-  };
-
-  buildInputs = [
-    pbr
-  ];
-
-  propagatedBuildInputs = [
-    pyelftools
-  ];
-
-  # integration tests require docker and networking
-  disabledTestPaths = [ "tests/integration" ];
-
-  checkInputs = [
-    pretend
-    pytestCheckHook
-  ];
-
-  makeWrapperArgs = [
-    ''--prefix PATH : ${patchelf}/bin''
-  ];
-
-  meta = with lib; {
-    description = "Auditing and relabeling cross-distribution Linux wheels";
-    homepage = "https://github.com/pypa/auditwheel";
-    license = with licenses; [
-      mit  # auditwheel and nibabel
-      bsd2  # from https://github.com/matthew-brett/delocate
-      bsd3  # from https://sources.gentoo.org/cgi-bin/viewvc.cgi/gentoo-projects/pax-utils/lddtree.py
-    ];
-    maintainers = with maintainers; [ davhau ];
-  };
-}
diff --git a/pkgs/tools/package-management/auditwheel/default.nix b/pkgs/tools/package-management/auditwheel/default.nix
new file mode 100644
index 000000000000..0a7333fc7e3e
--- /dev/null
+++ b/pkgs/tools/package-management/auditwheel/default.nix
@@ -0,0 +1,53 @@
+{ lib
+, buildPythonApplication
+, fetchPypi
+, patchelf
+, pbr
+, pretend
+, pyelftools
+, pytestCheckHook
+, pythonOlder
+}:
+
+buildPythonApplication rec {
+  pname = "auditwheel";
+  version = "4.0.0";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "03a079fe273f42336acdb5953ff5ce7578f93ca6a832b16c835fe337a1e2bd4a";
+  };
+
+  nativeBuildInputs = [
+    pbr
+  ];
+
+  propagatedBuildInputs = [
+    pyelftools
+  ];
+
+  # integration tests require docker and networking
+  disabledTestPaths = [ "tests/integration" ];
+
+  checkInputs = [
+    pretend
+    pytestCheckHook
+  ];
+
+  makeWrapperArgs = [
+    ''--prefix PATH : ${patchelf}/bin''
+  ];
+
+  meta = with lib; {
+    description = "Auditing and relabeling cross-distribution Linux wheels";
+    homepage = "https://github.com/pypa/auditwheel";
+    license = with licenses; [
+      mit  # auditwheel and nibabel
+      bsd2  # from https://github.com/matthew-brett/delocate
+      bsd3  # from https://sources.gentoo.org/cgi-bin/viewvc.cgi/gentoo-projects/pax-utils/lddtree.py
+    ];
+    maintainers = with maintainers; [ davhau ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 99786e6837e0..cb038e1bea87 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -804,6 +804,8 @@ in
 
   albert = libsForQt5.callPackage ../applications/misc/albert {};
 
+  auditwheel = python3Packages.callPackage ../tools/package-management/auditwheel { };
+
   gobgp = callPackage ../tools/networking/gobgp { };
 
   metapixel = callPackage ../tools/graphics/metapixel { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index deefc30fccfd..0d75625019bf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -605,8 +605,6 @@ in {
 
   audiotools = callPackage ../development/python-modules/audiotools { };
 
-  auditwheel = callPackage ../development/python-modules/auditwheel { };
-
   augeas = callPackage ../development/python-modules/augeas {
     inherit (pkgs) augeas;
   };
