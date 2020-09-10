From: "Kyle Wanzek" <kyle@bookbub.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] This one?
Date: Thu, 10 Sep 2020 14:14:16 +0000
Message-ID: <97663.patch.790308419d8b@nixpkgs.nixlore.dev>
In-Reply-To: <97663@nixpkgs.nixlore.dev>
References: <97663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97663/commits/790308419d8b87ca0702b21b9f33ffb6244a9bff
X-GitHub-Login: kyle-bookbub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/cpython/3.5/no-ldconfig.patch     | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/3.5/no-ldconfig.patch b/pkgs/development/interpreters/python/cpython/3.5/no-ldconfig.patch
index fb2c7bd4a954..a8f1ec157e4f 100644
--- a/pkgs/development/interpreters/python/cpython/3.5/no-ldconfig.patch
+++ b/pkgs/development/interpreters/python/cpython/3.5/no-ldconfig.patch
@@ -12,9 +12,9 @@ diff --git a/Lib/ctypes/util.py b/Lib/ctypes/util.py
 index 7684eab81d..e9957d7951 100644
 --- a/Lib/ctypes/util.py
 +++ b/Lib/ctypes/util.py
-@@ -95,46 +95,7 @@ elif os.name == "posix":
+@@ -94,28 +94,7 @@ elif os.name == "posix":
      import re, tempfile
- 
+
      def _findLib_gcc(name):
 -        expr = r'[^\(\)\s]*lib%s\.[^\(\)\s]*' % re.escape(name)
 -        fdout, ccout = tempfile.mkstemp()
@@ -38,9 +38,9 @@ index 7684eab81d..e9957d7951 100644
 -        if not res:
 -            return None
 -        return res.group(0)
-+        return None
- 
++        return None 
  
+
      if sys.platform == "sunos5":
 @@ -256,34 +217,7 @@ elif os.name == "posix":
      else:
