From: "Marcus Boyd" <mwb@geosol.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spyder_3: remove broken gui app
Date: Mon, 12 Oct 2020 22:54:01 +0000
Message-ID: <100366.patch.348b0f6e349e@nixpkgs.nixlore.dev>
In-Reply-To: <100366@nixpkgs.nixlore.dev>
References: <100366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100366/commits/348b0f6e349eb32ea43450ae2ec96a573bb9e93d
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A recent update to Qt broke the gui app. This library is only used for
cq-editor and still works fine for that purpose, so this patch just
trims the gui app stuff out of setup.py.
---
 pkgs/development/python-modules/spyder/3.nix  | 11 +++-
 .../python-modules/spyder/3_no_app.patch      | 55 +++++++++++++++++++
 2 files changed, 64 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/spyder/3_no_app.patch

diff --git a/pkgs/development/python-modules/spyder/3.nix b/pkgs/development/python-modules/spyder/3.nix
index cac20ad6fce5..d8a1e3cc5cd5 100644
--- a/pkgs/development/python-modules/spyder/3.nix
+++ b/pkgs/development/python-modules/spyder/3.nix
@@ -21,8 +21,7 @@ buildPythonPackage rec {
     pygments qtpy pyzmq chardet pyqtwebengine
   ];
 
-  # tests fail with a segfault
-  doCheck = false;
+  patches = [ ./3_no_app.patch ];
 
   postPatch = ''
     # remove dependency on pyqtwebengine
@@ -31,6 +30,14 @@ buildPythonPackage rec {
     substituteInPlace setup.py --replace "pyqt5<5.13" "pyqt5"
   '';
 
+  # tests fail with a segfault
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "spyder.utils.icon_manager"
+    "spyder.widgets.sourcecode.codeeditor"
+  ];
+
   meta = with stdenv.lib; {
     description = "Library providing a scientific python development environment";
     longDescription = ''
diff --git a/pkgs/development/python-modules/spyder/3_no_app.patch b/pkgs/development/python-modules/spyder/3_no_app.patch
new file mode 100644
index 000000000000..170a1ceb5625
--- /dev/null
+++ b/pkgs/development/python-modules/spyder/3_no_app.patch
@@ -0,0 +1,55 @@
+diff --git a/setup.py b/setup.py
+index 37b3a0a..5a50a2f 100644
+--- a/setup.py
++++ b/setup.py
+@@ -83,19 +83,7 @@ def get_subpackages(name):
+ 
+ def get_data_files():
+     """Return data_files in a platform dependent manner"""
+-    if sys.platform.startswith('linux'):
+-        if PY3:
+-            data_files = [('share/applications', ['scripts/spyder3.desktop']),
+-                          ('share/icons', ['img_src/spyder3.png']),
+-                          ('share/metainfo', ['scripts/spyder3.appdata.xml'])]
+-        else:
+-            data_files = [('share/applications', ['scripts/spyder.desktop']),
+-                          ('share/icons', ['img_src/spyder.png'])]
+-    elif os.name == 'nt':
+-        data_files = [('scripts', ['img_src/spyder.ico',
+-                                   'img_src/spyder_reset.ico'])]
+-    else:
+-        data_files = []
++    data_files = []
+     return data_files
+ 
+ 
+@@ -130,13 +118,8 @@ CMDCLASS = {'install_data': MyInstallData}
+ #==============================================================================
+ # Main scripts
+ #==============================================================================
+-# NOTE: the '[...]_win_post_install.py' script is installed even on non-Windows
+-# platforms due to a bug in pip installation process (see Issue 1158)
+-SCRIPTS = ['%s_win_post_install.py' % NAME]
+-if PY3 and sys.platform.startswith('linux'):
+-    SCRIPTS.append('spyder3')
+-else:
+-    SCRIPTS.append('spyder')
++# None, because this is a library in nixpkgs not an app
++SCRIPTS = []
+ 
+ 
+ #==============================================================================
+@@ -265,12 +248,7 @@ if 'setuptools' in sys.modules:
+     setup_args['install_requires'] = install_requires
+     setup_args['extras_require'] = extras_require
+ 
+-    setup_args['entry_points'] = {
+-        'gui_scripts': [
+-            '{} = spyder.app.start:main'.format(
+-                'spyder3' if PY3 else 'spyder')
+-        ]
+-    }
++    setup_args['entry_points'] = {}
+ 
+     setup_args.pop('scripts', None)
+ 
