From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python_magic: 0.4.22 -> 0.4.24
Date: Fri, 30 Jul 2021 08:30:15 +0000
Message-ID: <132000.c889731694@nixpkgs.nixlore.dev>
In-Reply-To: <132000@nixpkgs.nixlore.dev>
References: <132000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132000#issuecomment-889731694
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't tested, but I think this should do the trick:

```diff
diff --git i/magic/loader.py w/magic/loader.py
index 931f161..b8096d1 100644
--- i/magic/loader.py
+++ w/magic/loader.py
@@ -35,16 +35,12 @@ def _lib_candidates():
 
 
 def load_lib():
+  lib = '@libmagic@'
 
-  for lib in _lib_candidates():
-    # find_library returns None when lib not found
-    if lib is None:
-      continue
-    try:
-      return ctypes.CDLL(lib)
-    except OSError:
-      pass
-  else:
-    # It is better to raise an ImportError since we are importing magic module
-    raise ImportError('failed to find libmagic.  Check your installation')
+  try:
+    return ctypes.CDLL(lib)
+  except OSError:
+    pass
 
+  # It is better to raise an ImportError since we are importing magic module
+  raise ImportError('failed to find libmagic.  Check your installation')
```
