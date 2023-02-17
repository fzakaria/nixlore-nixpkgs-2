From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pelican: fix building default template
Date: Fri, 17 Feb 2023 23:19:35 +0000
Message-ID: <216882.patch.bac72c09fbc3@nixpkgs.nixlore.dev>
In-Reply-To: <216882@nixpkgs.nixlore.dev>
References: <216882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216882/commits/bac72c09fbc367808232cd95b9469c48558626f4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the files where copied from the nix store with the wrong
permissions and the default template failed to build.

https://github.com/getpelican/pelican/issues/1463
---
 .../python-modules/pelican/default.nix        |  4 ++
 .../pelican/writeable-output.diff             | 38 +++++++++++++++++++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/pelican/writeable-output.diff

diff --git a/pkgs/development/python-modules/pelican/default.nix b/pkgs/development/python-modules/pelican/default.nix
index 8fedf5c694b7..be01cc5c3027 100644
--- a/pkgs/development/python-modules/pelican/default.nix
+++ b/pkgs/development/python-modules/pelican/default.nix
@@ -43,6 +43,10 @@ buildPythonPackage rec {
     '';
   };
 
+  patches = [
+    ./writeable-output.diff
+  ];
+
   buildInputs = [
     glibcLocales
     pandoc
diff --git a/pkgs/development/python-modules/pelican/writeable-output.diff b/pkgs/development/python-modules/pelican/writeable-output.diff
new file mode 100644
index 000000000000..bbda50815b51
--- /dev/null
+++ b/pkgs/development/python-modules/pelican/writeable-output.diff
@@ -0,0 +1,38 @@
+diff --git a/pelican/utils.py b/pelican/utils.py
+index f3a01217..300ec204 100644
+--- a/pelican/utils.py
++++ b/pelican/utils.py
+@@ -300,7 +300,7 @@ def walk_error(err):
+             logger.info('Creating directory %s', dst_dir)
+             os.makedirs(dst_dir)
+         logger.info('Copying %s to %s', source_, destination_)
+-        copy_file_metadata(source_, destination_)
++        copy_file(source_, destination_)
+ 
+     elif os.path.isdir(source_):
+         if not os.path.exists(destination_):
+@@ -330,20 +330,17 @@ def walk_error(err):
+                 dst_path = os.path.join(dst_dir, o)
+                 if os.path.isfile(src_path):
+                     logger.info('Copying %s to %s', src_path, dst_path)
+-                    copy_file_metadata(src_path, dst_path)
++                    copy_file(src_path, dst_path)
+                 else:
+                     logger.warning('Skipped copy %s (not a file or '
+                                    'directory) to %s',
+                                    src_path, dst_path)
+ 
+ 
+-def copy_file_metadata(source, destination):
+-    '''Copy a file and its metadata (perm bits, access times, ...)'''
+-
+-    # This function is a workaround for Android python copystat
+-    # bug ([issue28141]) https://bugs.python.org/issue28141
++def copy_file(source, destination):
++    '''Copy a file'''
+     try:
+-        shutil.copy2(source, destination)
++        shutil.copyfile(source, destination)
+     except OSError as e:
+         logger.warning("A problem occurred copying file %s to %s; %s",
+                        source, destination, e)
