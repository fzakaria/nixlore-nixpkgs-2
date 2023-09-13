From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] sha256-to-hash.py: Gracefully handles errors, like invalid hashes in examples
Date: Wed, 13 Sep 2023 14:49:55 +0000
Message-ID: <254967.patch.a0b1f164af94@nixpkgs.nixlore.dev>
In-Reply-To: <254967@nixpkgs.nixlore.dev>
References: <254967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254967/commits/a0b1f164af944c6a23e01f390476c6bd277fbca2
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/sha256-to-SRI.py | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/maintainers/scripts/sha256-to-SRI.py b/maintainers/scripts/sha256-to-SRI.py
index 938ec20aca4d..ae9940d00b43 100755
--- a/maintainers/scripts/sha256-to-SRI.py
+++ b/maintainers/scripts/sha256-to-SRI.py
@@ -4,13 +4,12 @@
 from contextlib import contextmanager
 from pathlib import Path
 
-import re
+import logging, re
 
 
 nix32alphabet = "0123456789abcdfghijklmnpqrsvwxyz"
 nix32inverted  = { c: i for i, c in enumerate(nix32alphabet) }
 
-
 def nix32decode(s: str) -> bytes:
     # only support sha256 hashes for now
     assert len(s) == 52
@@ -60,9 +59,7 @@ def sha256toSRI(m: re.Match) -> str:
         from base64 import b64decode
         return toSRI(b64decode(m['base64']))
 
-    begin, end = m.span()
-    raise ValueError("Got a match where none of the groups captured:\n"
-                     f"'{m.string[begin:end]}'")
+    raise ValueError("Got a match where none of the groups captured")
 
 
 # Ohno I used evil, irregular backrefs instead of making 2 variants  ^^'
@@ -73,10 +70,22 @@ _def_re = re.compile(
 )
 
 def defToSRI(s: str) -> str:
-    return _def_re.sub(
-        lambda m: f'hash = "{sha256toSRI(m)}";',
-        s,
-    )
+    def f(m: re.Match[str]) -> str:
+        try:
+            return f'hash = "{sha256toSRI(m)}";'
+
+        except ValueError as exn:
+            begin, end = m.span()
+            match = m.string[begin:end]
+
+            logging.error(
+                f"Skipping '%s': an exception was raised during rewriting",
+                match,
+                exc_info = exn,
+            )
+            return match
+
+    return _def_re.sub(f, s)
 
 
 @contextmanager
