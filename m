From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] noto-fonts-emoji-monochrome: Validate cached SRI hashes
Date: Sat, 09 Sep 2023 01:52:44 +0000
Message-ID: <254149.patch.c5ad070379ef@nixpkgs.nixlore.dev>
In-Reply-To: <254149@nixpkgs.nixlore.dev>
References: <254149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254149/commits/c5ad070379efbc17602151bf14cfb871d5ba4919
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hedges against a buggy version of the script generating data
that is then blindly reused even after the bug is fixed.
---
 pkgs/data/fonts/noto-fonts/noto-emoji.py | 31 +++++++++++++++++++++---
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/fonts/noto-fonts/noto-emoji.py b/pkgs/data/fonts/noto-fonts/noto-emoji.py
index 2fa60120049f..31e27d922220 100755
--- a/pkgs/data/fonts/noto-fonts/noto-emoji.py
+++ b/pkgs/data/fonts/noto-fonts/noto-emoji.py
@@ -3,10 +3,10 @@
 
 from contextlib import contextmanager
 from pathlib import Path
-from typing import Iterable
+from typing import Iterable, Optional
 from urllib import request
 
-import json
+import hashlib, json
 
 
 def getMetadata(apiKey: str, family: str = "Noto Emoji"):
@@ -37,10 +37,10 @@ def hashUrl(url: str, *, hash: str = 'sha256'):
 
     The `hash` must be an algorithm name `hashlib.new` accepts.
     '''
-    import hashlib
     with request.urlopen(url) as req:
         return hashlib.new(hash, req.read())
 
+
 def sriEncode(h) -> str:
     '''Encode a hash in the SRI format.
 
@@ -50,6 +50,29 @@ def sriEncode(h) -> str:
     from base64 import b64encode
     return f"{h.name}-{b64encode(h.digest()).decode()}"
 
+def validateSRI(sri: Optional[str]) -> Optional[str]:
+    '''Decode an SRI hash, return `None` if invalid.
+
+    This is not a full SRI hash parser, hash options aren't supported.
+    '''
+    from base64 import b64decode
+
+    if sri is None:
+        return None
+
+    try:
+        hashName, b64 = sri.split('-', 1)
+
+        h = hashlib.new(hashName)
+        digest = b64decode(b64, validate=True)
+        assert len(digest) == h.digest_size
+
+    except:
+        return None
+    else:
+        return sri
+
+
 def hashUrls(
     urls: Iterable[str],
     knownHashes: dict[str, str] = {},
@@ -60,7 +83,7 @@ def hashUrls(
     re-downloading files whose URL have not changed.
     '''
     return {
-        url: knownHashes.get(url) or sriEncode(hashUrl(url))
+        url: validateSRI(knownHashes.get(url)) or sriEncode(hashUrl(url))
         for url in urls
     }
 
