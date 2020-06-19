From: "Utku Demir" <me@utdemir.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] stream_layered_image: Use pathlib module for directory traversal
Date: Fri, 19 Jun 2020 07:45:53 +0000
Message-ID: <91084.patch.fa8f2bf34f3f@nixpkgs.nixlore.dev>
In-Reply-To: <91084@nixpkgs.nixlore.dev>
References: <91084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91084/commits/fa8f2bf34f3f065571670c59217f877a73868f8f
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../docker/stream_layered_image.py            | 31 +++++++++----------
 1 file changed, 15 insertions(+), 16 deletions(-)

diff --git a/pkgs/build-support/docker/stream_layered_image.py b/pkgs/build-support/docker/stream_layered_image.py
index a9de10f9efaa..4348513338d7 100644
--- a/pkgs/build-support/docker/stream_layered_image.py
+++ b/pkgs/build-support/docker/stream_layered_image.py
@@ -37,8 +37,8 @@ import re
 import sys
 import json
 import hashlib
+import pathlib
 import tarfile
-import itertools
 import threading
 from datetime import datetime
 from collections import namedtuple
@@ -90,21 +90,20 @@ def archive_paths_to(obj, paths, mtime, add_nix, filter=None):
             ti = tar.gettarinfo(os.path.join("/", path))
             tar.addfile(apply_filters(append_root(ti)))
 
-            for root, dirs, files in os.walk(path, topdown=True):
-                for name in itertools.chain(dirs, files):
-                    name = os.path.join(root, name)
-                    ti = append_root(tar.gettarinfo(name))
-
-                    # copy hardlinks as regular files
-                    if ti.islnk():
-                        ti.type = tarfile.REGTYPE
-
-                    ti = apply_filters(ti)
-                    if ti.isfile():
-                        with open(name, "rb") as f:
-                            tar.addfile(ti, f)
-                    else:
-                        tar.addfile(ti)
+            for filename in pathlib.Path(path).rglob("*"):
+                ti = append_root(tar.gettarinfo(filename))
+
+                # copy hardlinks as regular files
+                if ti.islnk():
+                    ti.type = tarfile.REGTYPE
+                    ti.linkname = ""
+
+                ti = apply_filters(ti)
+                if ti.isfile():
+                    with open(filename, "rb") as f:
+                        tar.addfile(ti, f)
+                else:
+                    tar.addfile(ti)
 
 
 class ExtractChecksum:
