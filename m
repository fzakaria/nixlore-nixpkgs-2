From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tifffile: remove old patch
Date: Thu, 24 Feb 2022 20:06:40 +0000
Message-ID: <161712.patch.f37faeefc3a0@nixpkgs.nixlore.dev>
In-Reply-To: <161712@nixpkgs.nixlore.dev>
References: <161712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161712/commits/f37faeefc3a0d5a662ff01b2cb45429105c20152
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tifffile/python2-regex-compat.patch       | 23 -------------------
 1 file changed, 23 deletions(-)
 delete mode 100644 pkgs/development/python-modules/tifffile/python2-regex-compat.patch

diff --git a/pkgs/development/python-modules/tifffile/python2-regex-compat.patch b/pkgs/development/python-modules/tifffile/python2-regex-compat.patch
deleted file mode 100644
index 7f4ec5764bb2..000000000000
--- a/pkgs/development/python-modules/tifffile/python2-regex-compat.patch
+++ /dev/null
@@ -1,23 +0,0 @@
---- a/setup.py	2019-02-20 18:52:12.000000000 +0100
-+++ b/setup.py	2019-03-02 13:55:39.014019260 +0100
-@@ -20,12 +20,6 @@
- 
- description = re.search(r'"""(.*)\.(?:\r\n|\r|\n)', code).groups()[0]
- 
--readme = re.search(r'(?:\r\n|\r|\n){2}"""(.*)"""(?:\r\n|\r|\n){2}from', code,
--                   re.MULTILINE | re.DOTALL).groups()[0]
--
--readme = '\n'.join([description, '=' * len(description)]
--                   + readme.splitlines()[1:])
--
- license = re.search(r'(# Copyright.*?(?:\r\n|\r|\n))(?:\r\n|\r|\n)+""', code,
-                     re.MULTILINE | re.DOTALL).groups()[0]
- 
-@@ -41,7 +35,6 @@
-     name='tifffile',
-     version=version,
-     description=description,
--    long_description=readme,
-     author='Christoph Gohlke',
-     author_email='cgohlke@uci.edu',
-     url='https://www.lfd.uci.edu/~gohlke/',
