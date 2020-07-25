From: "Adrian Gierakowski" <agierakowski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools.buildLayeredImage: fix /nix/store permissions (regression)
Date: Sat, 25 Jul 2020 11:30:15 +0000
Message-ID: <93811.patch.5a8eb3b50664@nixpkgs.nixlore.dev>
In-Reply-To: <93811@nixpkgs.nixlore.dev>
References: <93811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93811/commits/5a8eb3b5066416dfbdba967b1b37df261fabd1fd
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed to allow running image as non root user.

Fixes a regression introduced by #91084
---
 pkgs/build-support/docker/stream_layered_image.py | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/docker/stream_layered_image.py b/pkgs/build-support/docker/stream_layered_image.py
index 8ffd336fce49..ca93af2a23e7 100644
--- a/pkgs/build-support/docker/stream_layered_image.py
+++ b/pkgs/build-support/docker/stream_layered_image.py
@@ -74,6 +74,13 @@ def archive_paths_to(obj, paths, mtime, add_nix, filter=None):
         ti.gname = "root"
         return filter(ti)
 
+    # User for /nix and /nix/store, giving owner full permissions and
+    # read/execute to everyone else. The latter is needed to allow the
+    # executables in /nix/store to be ran by non root users.
+    def set_nix_dir_mode(ti):
+        ti.mode = 0o755
+        return ti
+
     def dir(path):
         ti = tarfile.TarInfo(path)
         ti.type = tarfile.DIRTYPE
@@ -84,8 +91,8 @@ def archive_paths_to(obj, paths, mtime, add_nix, filter=None):
         # these directories first when building layer tarballs. But
         # we don't need them on the customisation layer.
         if add_nix:
-            tar.addfile(apply_filters(dir("/nix")))
-            tar.addfile(apply_filters(dir("/nix/store")))
+            tar.addfile(apply_filters(set_nix_dir_mode(dir("/nix"))))
+            tar.addfile(apply_filters(set_nix_dir_mode(dir("/nix/store"))))
 
         for path in paths:
             path = pathlib.Path(path)
