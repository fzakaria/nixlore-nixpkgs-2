From: "deliciouslytyped" <47436522+deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qtile: refactoring to use setuptools_scm solution used in other places in nixpkgs
Date: Thu, 23 Jul 2020 14:49:57 +0000
Message-ID: <93705.patch.3aaf3f19cf40@nixpkgs.nixlore.dev>
In-Reply-To: <93705@nixpkgs.nixlore.dev>
References: <93705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93705/commits/3aaf3f19cf4037020486b977766f89e67878807f
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qtile/0004-Version-fallback-no-dotgit.patch     | 13 -------------
 pkgs/applications/window-managers/qtile/default.nix |  8 ++++----
 2 files changed, 4 insertions(+), 17 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/qtile/0004-Version-fallback-no-dotgit.patch

diff --git a/pkgs/applications/window-managers/qtile/0004-Version-fallback-no-dotgit.patch b/pkgs/applications/window-managers/qtile/0004-Version-fallback-no-dotgit.patch
deleted file mode 100644
index 5c310165499a..000000000000
--- a/pkgs/applications/window-managers/qtile/0004-Version-fallback-no-dotgit.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/setup.py b/setup.py
-index 12c7735f..3f9f26af 100755 
---- a/setup.py
-+++ b/setup.py
-@@ -90,7 +90,7 @@ def get_cffi_modules():
- 
- setup(
-     cmdclass={'install': CheckCairoXcb},
--    use_scm_version=True,
-+    use_scm_version={'fallback_version':'@version@'},
-     cffi_modules=get_cffi_modules(),
-     install_requires=["cffi>=1.0.0"],
- )
diff --git a/pkgs/applications/window-managers/qtile/default.nix b/pkgs/applications/window-managers/qtile/default.nix
index f4bbce371e54..eccf5c163a8e 100644
--- a/pkgs/applications/window-managers/qtile/default.nix
+++ b/pkgs/applications/window-managers/qtile/default.nix
@@ -20,7 +20,6 @@ python37Packages.buildPythonApplication rec {
     ./0001-Substitution-vars-for-absolute-paths.patch
     ./0002-Restore-PATH-and-PYTHONPATH.patch
     ./0003-Restart-executable.patch
-    ./0004-Version-fallback-no-dotgit.patch
   ];
 
   postPatch = ''
@@ -28,13 +27,14 @@ python37Packages.buildPythonApplication rec {
     substituteInPlace libqtile/pangocffi.py --subst-var-by glib ${glib.out}
     substituteInPlace libqtile/pangocffi.py --subst-var-by pango ${pango.out}
     substituteInPlace libqtile/backend/x11/xcursors.py --subst-var-by xcb-cursor ${xcbutilcursor.out}
-    substituteInPlace setup.py --subst-var-by version ${version} #TODO Figure out what the version is expected to look like.
   '';
 
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ glib libxcb cairo pango python37Packages.xcffib ];
 
-  pythonPath = with python37Packages; [ xcffib cairocffi-xcffib setuptools setuptools_scm ]; # TODO Why is this used instead of nativeBuildInputs?
+  pythonPath = with python37Packages; [ xcffib cairocffi-xcffib setuptools setuptools_scm ]; 
 
   postInstall = ''
     wrapProgram $out/bin/qtile \
@@ -43,7 +43,7 @@ python37Packages.buildPythonApplication rec {
       --run 'export QTILE_SAVED_PATH=$PATH'
   '';
 
-  doCheck = false; # Requires X server #TODO Would this not work with the usual nixos test infrastructure or xvfb?
+  doCheck = false; # Requires X server #TODO this can be worked out with the existing NixOS testing infrastructure.
 
   meta = with stdenv.lib; {
     homepage = "http://www.qtile.org/";
