From: "Gabriel Ebner" <gebner@gebner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beets: fix build with mutagen 1.45
Date: Sun, 06 Sep 2020 10:44:51 +0000
Message-ID: <97281.patch.f57605bc9b35@nixpkgs.nixlore.dev>
In-Reply-To: <97281@nixpkgs.nixlore.dev>
References: <97281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97281/commits/f57605bc9b35003fe7fdd82ee27c09cfb8967a0e
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/mutagen-1.43.patch | 30 ++++++++++++++++-------
 1 file changed, 21 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/audio/beets/mutagen-1.43.patch b/pkgs/tools/audio/beets/mutagen-1.43.patch
index 84cf1bab03ec..54d3291e8c0e 100644
--- a/pkgs/tools/audio/beets/mutagen-1.43.patch
+++ b/pkgs/tools/audio/beets/mutagen-1.43.patch
@@ -1,23 +1,35 @@
 Backport https://github.com/beetbox/mediafile/commit/b3343c4ee08d1251ae5e2344401a2f5892b4e868
 to Beets 1.4.9.
 
-diff --git i/setup.py w/setup.py
-index 79278f8..b8d6068 100755
---- i/setup.py
-+++ w/setup.py
+Also fixes WavpackTest failure: https://github.com/beetbox/mediafile/issues/34
+
+
+diff --git a/setup.py b/setup.py
+index 79278f8b..4b8103fa 100755
+--- a/setup.py
++++ b/setup.py
 @@ -87,7 +87,7 @@ setup(
  
      install_requires=[
          'six>=1.9',
 -        'mutagen>=1.33',
-+        'mutagen>=1.43',
++        'mutagen>=1.45',
          'unidecode',
          'musicbrainzngs>=0.4',
          'pyyaml',
-diff --git i/test/test_mediafile.py w/test/test_mediafile.py
-index 36a2c53..54ef9dd 100644
---- i/test/test_mediafile.py
-+++ w/test/test_mediafile.py
+diff --git a/test/test_mediafile.py b/test/test_mediafile.py
+index 36a2c53a..0ddde44e 100644
+--- a/test/test_mediafile.py
++++ b/test/test_mediafile.py
+@@ -888,7 +888,7 @@ class WavpackTest(ReadWriteTestBase, unittest.TestCase):
+         'bitrate': 109312,
+         'format': u'WavPack',
+         'samplerate': 44100,
+-        'bitdepth': 0,
++        'bitdepth': 16,
+         'channels': 1,
+     }
+ 
 @@ -912,7 +912,7 @@ class AIFFTest(ReadWriteTestBase, unittest.TestCase):
          'bitrate': 705600,
          'format': u'AIFF',
