From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.reportlab: ignore special casing for m1 macs
Date: Fri, 16 Sep 2022 13:10:07 +0000
Message-ID: <191493.patch.92e73bf492bb@nixpkgs.nixlore.dev>
In-Reply-To: <191493@nixpkgs.nixlore.dev>
References: <191493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191493/commits/92e73bf492bb55330eab36585ac360e20e8fa1bd
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 05beb70eb266c51660d1534ac4b6066cefbd08cf)
---
 .../python-modules/reportlab/darwin-m1-compat.patch | 13 +++++++++++++
 .../python-modules/reportlab/default.nix            |  4 ++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/python-modules/reportlab/darwin-m1-compat.patch

diff --git a/pkgs/development/python-modules/reportlab/darwin-m1-compat.patch b/pkgs/development/python-modules/reportlab/darwin-m1-compat.patch
new file mode 100644
index 000000000000..5c9d4404f97e
--- /dev/null
+++ b/pkgs/development/python-modules/reportlab/darwin-m1-compat.patch
@@ -0,0 +1,13 @@
+diff --git a/setup.py b/setup.py
+index 7625074..b3aa2fc 100644
+--- a/setup.py
++++ b/setup.py
+@@ -249,7 +249,7 @@ class inc_lib_dirs:
+             aDir(L, os.path.join("/usr/lib", "python%s" % sys.version[:3], "config"))
+         elif platform == "darwin":
+             machine = sysconfig_platform.split('-')[-1]
+-            if machine=='arm64' or os.environ.get('ARCHFLAGS','')=='-arch arm64':
++            if False and machine=='arm64' or os.environ.get('ARCHFLAGS','')=='-arch arm64':
+                 #print('!!!!! detected darwin arm64 build')
+                 #probably an M1
+                 target = pjoin(
diff --git a/pkgs/development/python-modules/reportlab/default.nix b/pkgs/development/python-modules/reportlab/default.nix
index 35289d3b5d4b..53548d4ae442 100644
--- a/pkgs/development/python-modules/reportlab/default.nix
+++ b/pkgs/development/python-modules/reportlab/default.nix
@@ -19,6 +19,10 @@ in buildPythonPackage rec {
     sha256 = "sha256-XQzDaCRWrSExUPbb/+fUfqtzfYCeUXwxYQM3a+VI+4Q=";
   };
 
+  patches = [
+    ./darwin-m1-compat.patch
+  ];
+
   checkInputs = [ glibcLocales ];
 
   buildInputs = [ ft pillow ];
