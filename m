From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] update-python-libraries: detect fetchers more flexibly
Date: Mon, 08 May 2023 18:12:46 +0000
Message-ID: <230747.patch.6d1ccc6e5828@nixpkgs.nixlore.dev>
In-Reply-To: <230747@nixpkgs.nixlore.dev>
References: <230747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230747/commits/6d1ccc6e58286317bef2645adbbbfba0cc835ef5
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows Python applications, which are likely to use fetchers via an
attribute path, to be updated as well.
---
 .../update-python-libraries.py                    | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py b/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py
index 55bea74b6024..4e8ef00dba4e 100755
--- a/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py
+++ b/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py
@@ -347,18 +347,19 @@ FORMATS = {
     'flit'              :   'tar.gz'
 }
 
+
+FETCHER_RE = re.compile(f'src = (?:\\w+\\.)*({"|".join([re.escape(fetcher) for fetcher in FETCHERS.keys()])})')
+
+
 def _determine_fetcher(text):
-    # Count occurrences of fetchers.
-    nfetchers = sum(text.count('src = {}'.format(fetcher)) for fetcher in FETCHERS.keys())
+    # Find occurrences of fetchers.
+    found = FETCHER_RE.findall(text)
+    nfetchers = len(found)
     if nfetchers == 0:
         raise ValueError("no fetcher.")
     elif nfetchers > 1:
         raise ValueError("multiple fetchers.")
-    else:
-        # Then we check which fetcher to use.
-        for fetcher in FETCHERS.keys():
-            if 'src = {}'.format(fetcher) in text:
-                return fetcher
+    return found[0]
 
 
 def _determine_extension(text, fetcher):
