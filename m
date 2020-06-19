From: "Utku Demir" <me@utdemir.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] stream_layered_image: Use more descriptive variable name
Date: Fri, 19 Jun 2020 07:45:50 +0000
Message-ID: <91084.patch.87a538e149cb@nixpkgs.nixlore.dev>
In-Reply-To: <91084@nixpkgs.nixlore.dev>
References: <91084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91084/commits/87a538e149cbf41361afda3b417eac1632f00c5b
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/stream_layered_image.py | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/docker/stream_layered_image.py b/pkgs/build-support/docker/stream_layered_image.py
index d7267b25672d..bbad5f5023c4 100644
--- a/pkgs/build-support/docker/stream_layered_image.py
+++ b/pkgs/build-support/docker/stream_layered_image.py
@@ -160,9 +160,9 @@ def add_layer_dir(tar, paths, mtime, add_nix=True, filter=None):
     (checksum, size) = extract_checksum.extract()
 
     path = f"{checksum}/layer.tar"
-    ti = tarfile.TarInfo(path)
-    ti.size = size
-    ti.mtime = mtime
+    layer_tarinfo = tarfile.TarInfo(path)
+    layer_tarinfo.size = size
+    layer_tarinfo.mtime = mtime
 
     # Then actually stream the contents to the outer tarball.
     read_fd, write_fd = os.pipe()
@@ -184,7 +184,7 @@ def add_layer_dir(tar, paths, mtime, add_nix=True, filter=None):
         # exception handler, and the 'addfile' call will fail since it
         # won't be able to read required amount of bytes.
         threading.Thread(target=producer).start()
-        tar.addfile(ti, read)
+        tar.addfile(layer_tarinfo, read)
 
     return LayerInfo(size=size, checksum=checksum, path=path, paths=paths)
 
