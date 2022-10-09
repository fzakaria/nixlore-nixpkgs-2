From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update-python-libraries: fix namespaced fetchers
Date: Sun, 09 Oct 2022 16:09:05 +0000
Message-ID: <195248.patch.d307d7a57521@nixpkgs.nixlore.dev>
In-Reply-To: <195248@nixpkgs.nixlore.dev>
References: <195248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195248/commits/d307d7a57521f78ba7c920d8d7a2e3daa7be9aa8
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some package expressions look like this:

	python3Packages.buildPythonApplication rec {
	  pname = "patatt";
	  version = "0.6.2";

	  src = python3Packages.fetchPypi {

These expressions, where fetchPypi is not a top-level binding, would
end up with an updateScript provided by buildPythonApplication that
would always fail, because update-python-libraries couldn't handle the
"python3Packages." prefix to the fetcher.  And because the
updateScript failed, nixpkgs-update wouldn't fall back to its default
update logic, so r-ryantm would never update these packages.

Here I've fixed that with a regular expression.  It would be nicer if
we could just instantiate the expression and look at the URL rather
than trying to parse the expression, but I don't have the capacity to
look into a big change like that at the moment.
---
 .../update-python-libraries/update-python-libraries.py     | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py b/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py
index 3843497d94e5..a210fcfaa667 100755
--- a/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py
+++ b/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py
@@ -249,15 +249,16 @@ FORMATS = {
 
 def _determine_fetcher(text):
     # Count occurences of fetchers.
-    nfetchers = sum(text.count('src = {}'.format(fetcher)) for fetcher in FETCHERS.keys())
+    matches = {fetcher: len(re.findall(f'src = (.*\.)?{fetcher}', text)) for fetcher in FETCHERS.keys()}
+    nfetchers = sum(matches.values())
     if nfetchers == 0:
         raise ValueError("no fetcher.")
     elif nfetchers > 1:
         raise ValueError("multiple fetchers.")
     else:
         # Then we check which fetcher to use.
-        for fetcher in FETCHERS.keys():
-            if 'src = {}'.format(fetcher) in text:
+        for fetcher, count in matches.items():
+            if count > 0:
                 return fetcher
 
 
