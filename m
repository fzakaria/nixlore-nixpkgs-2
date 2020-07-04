From: "Utku Demir" <me@utdemir.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dockerTools.streamLayeredImage: Correctly copy hardlinks
Date: Sat, 04 Jul 2020 10:06:42 +0000
Message-ID: <92255.patch.2ae2186dfda2@nixpkgs.nixlore.dev>
In-Reply-To: <92255@nixpkgs.nixlore.dev>
References: <92255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92255/commits/2ae2186dfda22ee49b8ab1027643bd11909246d5
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/stream_layered_image.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/docker/stream_layered_image.py b/pkgs/build-support/docker/stream_layered_image.py
index 609af30c8bb3..9a13878a783d 100644
--- a/pkgs/build-support/docker/stream_layered_image.py
+++ b/pkgs/build-support/docker/stream_layered_image.py
@@ -97,6 +97,7 @@ def archive_paths_to(obj, paths, mtime, add_nix, filter=None):
                 if ti.islnk():
                     ti.type = tarfile.REGTYPE
                     ti.linkname = ""
+                    ti.size = filename.stat().st_size
 
                 ti = apply_filters(ti)
                 if ti.isfile():
