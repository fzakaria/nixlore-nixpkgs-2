From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.jupyterlab: fix yarn.lock permissions for labextension
Date: Thu, 08 Apr 2021 15:13:20 +0000
Message-ID: <118821.patch.3709b8f9ae7f@nixpkgs.nixlore.dev>
In-Reply-To: <118821@nixpkgs.nixlore.dev>
References: <118821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118821/commits/3709b8f9ae7f95ac9668c378894831275b5be016
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds a patch which fixes the following issue that affects mainly nix
users only:

https://github.com/jupyterlab/jupyterlab/issues/7525
---
 .../python-modules/jupyterlab/default.nix           |  5 +++++
 .../jupyterlab/yarn-lock-permissions.patch          | 13 +++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/python-modules/jupyterlab/yarn-lock-permissions.patch

diff --git a/pkgs/development/python-modules/jupyterlab/default.nix b/pkgs/development/python-modules/jupyterlab/default.nix
index f22b52b25b6a..47f94a98a2bc 100644
--- a/pkgs/development/python-modules/jupyterlab/default.nix
+++ b/pkgs/development/python-modules/jupyterlab/default.nix
@@ -18,6 +18,11 @@ buildPythonPackage rec {
     sha256 = "929c60d7fb4aa704084c02d8ededc209b8b378e0b3adab46158b7fa6acc24230";
   };
 
+  patches = [
+    # Fix https://github.com/jupyterlab/jupyterlab/issues/7525
+    ./yarn-lock-permissions.patch
+  ];
+
   propagatedBuildInputs = [ jupyterlab_server notebook jupyter-packaging nbclassic ];
 
   makeWrapperArgs = [
diff --git a/pkgs/development/python-modules/jupyterlab/yarn-lock-permissions.patch b/pkgs/development/python-modules/jupyterlab/yarn-lock-permissions.patch
new file mode 100644
index 000000000000..4c438fb79064
--- /dev/null
+++ b/pkgs/development/python-modules/jupyterlab/yarn-lock-permissions.patch
@@ -0,0 +1,13 @@
+diff --git a/jupyterlab/commands.py b/jupyterlab/commands.py
+index 154ceb307..d14485ea1 100644
+--- a/jupyterlab/commands.py
++++ b/jupyterlab/commands.py
+@@ -1248,6 +1248,8 @@ class _AppHandler(object):
+                 f.write(template)
+         elif not osp.exists(lock_path):
+             shutil.copy(lock_template, lock_path)
++            import stat
++            os.chmod(lock_path, stat.S_IWRITE | stat.S_IREAD)
+ 
+     def _get_package_template(self, silent=False):
+         """Get the template the for staging package.json file.
