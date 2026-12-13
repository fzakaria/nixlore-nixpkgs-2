From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picard: fix build with pyobjc 13.1
Date: Sun, 13 Dec 2026 15:18:10 +0000
Message-ID: <601892.patch.e45a7c80f97d@nixpkgs.nixlore.dev>
In-Reply-To: <601892@nixpkgs.nixlore.dev>
References: <601892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601892/commits/e45a7c80f97df1a5274576eb7a9a87131e04a727
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picard/package.nix     |  6 ++++++
 pkgs/by-name/pi/picard/pyobjc-13.patch | 15 +++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/by-name/pi/picard/pyobjc-13.patch

diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
index a9440faae5a5..fea48981344e 100644
--- a/pkgs/by-name/pi/picard/package.nix
+++ b/pkgs/by-name/pi/picard/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   python3Packages,
   fetchFromGitHub,
+  fetchpatch,
 
   gettext,
   qt6,
@@ -26,6 +27,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     tag = "release-${finalAttrs.version}";
     hash = "sha256-vm4YUEF9CekhbHImKx9sYvVSQsEm0Iuq+MyV2uRdUJE=";
   };
+  patches = [
+    # A manual backport of:
+    # https://github.com/metabrainz/picard/pull/3634
+    ./pyobjc-13.patch
+  ];
 
   nativeBuildInputs = [
     gettext
diff --git a/pkgs/by-name/pi/picard/pyobjc-13.patch b/pkgs/by-name/pi/picard/pyobjc-13.patch
new file mode 100644
index 000000000000..7d761eccac90
--- /dev/null
+++ b/pkgs/by-name/pi/picard/pyobjc-13.patch
@@ -0,0 +1,15 @@
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -35,9 +35,9 @@
+     "Markdown~=3.2",
+     "mutagen~=1.45",
+     "PyJWT~=2.0",
+-    "pyobjc-core>=6.2, <13; sys_platform == 'darwin'",
+-    "pyobjc-framework-Cocoa>=6.2, <13; sys_platform == 'darwin'",
+-    "pyobjc-framework-MediaPlayer>=6.2, <13; sys_platform == 'darwin'",
++    "pyobjc-core>=6.2, <14; sys_platform == 'darwin'",
++    "pyobjc-framework-Cocoa>=6.2, <14; sys_platform == 'darwin'",
++    "pyobjc-framework-MediaPlayer>=6.2, <14; sys_platform == 'darwin'",
+     "PyQt6>=6.6.1, <6.12",
+     "pywin32; sys_platform == 'win32'",
+     "PyYAML>=5.1, <7",
