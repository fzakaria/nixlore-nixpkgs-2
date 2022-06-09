From: "Marco A L Barbosa" <malbarbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mu-editor: init at 1.1.0-alpha.2
Date: Thu, 09 Jun 2022 13:36:46 +0000
Message-ID: <177034.patch.2c0423f79b27@nixpkgs.nixlore.dev>
In-Reply-To: <177034@nixpkgs.nixlore.dev>
References: <177034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177034/commits/2c0423f79b27965a1fba2f074aa5c54f6a03002d
X-GitHub-Login: malbarbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/mu/default.nix      | 58 +++++++++++++++++++
 .../editors/mu/fix-dependencies.patch         | 33 +++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 93 insertions(+)
 create mode 100644 pkgs/applications/editors/mu/default.nix
 create mode 100644 pkgs/applications/editors/mu/fix-dependencies.patch

diff --git a/pkgs/applications/editors/mu/default.nix b/pkgs/applications/editors/mu/default.nix
new file mode 100644
index 000000000000..83b677100930
--- /dev/null
+++ b/pkgs/applications/editors/mu/default.nix
@@ -0,0 +1,58 @@
+{ lib
+, fetchFromGitHub
+, qt5
+, python3
+}:
+
+let
+  python = python3.override {
+    packageOverrides = self: super: {
+      pyqt5 = super.pyqt5.override { withSerialport = true; };
+    };
+  };
+in python.pkgs.buildPythonApplication rec {
+  pname = "mu-editor";
+  version = "1.1.0-alpha.2";
+
+  src = fetchFromGitHub {
+    owner = "mu-editor";
+    repo = "mu";
+    rev = "${version}";
+    sha256 = "sha256-I38Jy1ArMUKtxCNnAFndA6fpUi0TJP+QJNlU1YzfYL8=";
+  };
+
+  patches = [
+    ./fix-dependencies.patch
+  ];
+
+  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
+
+  propagatedBuildInputs = with python.pkgs; [
+    appdirs
+    black
+    flask
+    nudatus
+    pgzero
+    pycodestyle
+    pyflakes
+    pyqt5
+    pyqtchart
+    pyserial
+    qscintilla-qt5
+    qtconsole
+    semver
+  ];
+
+  dontWrapQtApps = true;
+
+  doCheck = false;
+
+  makeWrapperArgs = [ "\${qtWrapperArgs[@]}" ];
+
+  meta = with lib; {
+    description = "A small, simple editor for beginner Python programmers. Written in Python and Qt5.";
+    homepage = "https://codewith.mu/";
+    license = with licenses; [ gpl3Plus ];
+    maintainers = with maintainers; [ malbarbo ];
+  };
+}
diff --git a/pkgs/applications/editors/mu/fix-dependencies.patch b/pkgs/applications/editors/mu/fix-dependencies.patch
new file mode 100644
index 000000000000..d32984b6b40f
--- /dev/null
+++ b/pkgs/applications/editors/mu/fix-dependencies.patch
@@ -0,0 +1,33 @@
+diff --git a/setup.py b/setup.py
+index c7f1a86..d7c1fec 100644
+--- a/setup.py
++++ b/setup.py
+@@ -21,19 +21,19 @@ with open(os.path.join(base_dir, 'CHANGES.rst'), encoding='utf8') as f:
+ 
+ 
+ install_requires = [
+-    'PyQt5==5.12.1;"arm" not in platform_machine',
+-    'QScintilla==2.11.1;"arm" not in platform_machine',
+-    'PyQtChart==5.12;"arm" not in platform_machine',
+-    'pycodestyle==2.4.0',
+-    'pyflakes==2.0.0',
+-    'pyserial==3.4',
+-    'qtconsole==4.4.3',
+-    'pgzero==1.2',
++    'PyQt5>=5.12.1;"arm" not in platform_machine',
++    'QScintilla>=2.11.1;"arm" not in platform_machine',
++    'PyQtChart>=5.12;"arm" not in platform_machine',
++    'pycodestyle>=2.4.0',
++    'pyflakes>=2.0.0',
++    'pyserial>=3.4',
++    'qtconsole>=4.4.3',
++    'pgzero>=1.2',
+     'appdirs>=1.4.3',
+     'semver>=2.8.0',
+     'nudatus>=0.0.3',
+     'black>=18.9b0;python_version > "3.5"',
+-    'Flask==1.0.2',
++    'Flask>=1.0.2',
+ ]
+ 
+ 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a3f93bdfe181..c6294202312d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28343,6 +28343,8 @@ with pkgs;
 
   mtpaint = callPackage ../applications/graphics/mtpaint { };
 
+  mu-editor = callPackage ../applications/editors/mu { };
+
   mu-repo = python3Packages.callPackage ../applications/misc/mu-repo { };
 
   mucommander = callPackage ../applications/misc/mucommander { };
