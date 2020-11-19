From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.breezy: remove dulwich optional dependency
Date: Thu, 19 Nov 2020 21:14:44 +0000
Message-ID: <104309.patch.e8dcac7e5249@nixpkgs.nixlore.dev>
In-Reply-To: <104309@nixpkgs.nixlore.dev>
References: <104309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104309/commits/e8dcac7e52498efbe8d066d8b6dc735b9bc0252d
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/breezy/default.nix         |  8 +++++--
 .../breezy/remove-dulwich.patch               | 21 +++++++++++++++++++
 2 files changed, 27 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/breezy/remove-dulwich.patch

diff --git a/pkgs/development/python-modules/breezy/default.nix b/pkgs/development/python-modules/breezy/default.nix
index 79a80451d028..674ce170c685 100644
--- a/pkgs/development/python-modules/breezy/default.nix
+++ b/pkgs/development/python-modules/breezy/default.nix
@@ -4,7 +4,6 @@
 , configobj
 , six
 , fastimport
-, dulwich
 , launchpadlib
 , testtools
 }:
@@ -18,10 +17,15 @@ buildPythonPackage rec {
     sha256 = "50f16bc7faf299f98fe58573da55b0664078f94b1a0e7f0ce9e1e6a0d47e68e0";
   };
 
-  propagatedBuildInputs = [ configobj six fastimport dulwich launchpadlib ];
+  propagatedBuildInputs = [ configobj six fastimport launchpadlib ];
 
   checkInputs = [ testtools ];
 
+  # breezy works without dulwich, and it's failing to build
+  patches = [
+    ./remove-dulwich.patch
+  ];
+
   # There is a conflict with their `lazy_import` and plugin tests
   doCheck = false;
 
diff --git a/pkgs/development/python-modules/breezy/remove-dulwich.patch b/pkgs/development/python-modules/breezy/remove-dulwich.patch
new file mode 100644
index 000000000000..874c56c9dabf
--- /dev/null
+++ b/pkgs/development/python-modules/breezy/remove-dulwich.patch
@@ -0,0 +1,21 @@
+diff --git a/setup.py b/setup.py
+index 2662fc7..5909207 100755
+--- a/setup.py
++++ b/setup.py
+@@ -68,7 +68,6 @@ META_INFO = {
+         # Technically, Breezy works without these two dependencies too. But there's
+         # no way to enable them by default and let users opt out.
+         'fastimport>=0.9.8',
+-        'dulwich>=0.19.11',
+         ],
+     'extras_require': {
+         'fastimport': [],
+@@ -481,7 +480,7 @@ def get_svn_py2exe_info(includes, excludes, packages):
+ 
+ 
+ def get_git_py2exe_info(includes, excludes, packages):
+-    packages.append('dulwich')
++    return
+ 
+ 
+ def get_fastimport_py2exe_info(includes, excludes, packages):
