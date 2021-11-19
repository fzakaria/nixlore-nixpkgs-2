From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] update-python-libraries.py: fetchPypi -> fetchFromPyPI
Date: Fri, 19 Nov 2021 00:23:27 +0000
Message-ID: <146564.patch.f2eda86cdac6@nixpkgs.nixlore.dev>
In-Reply-To: <146564@nixpkgs.nixlore.dev>
References: <146564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146564/commits/f2eda86cdac633327d27c54de0259d6b73f524d6
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../update-python-libraries/update-python-libraries.py       | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py b/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py
index d3642592ae43..5aa8ca4387e9 100755
--- a/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py
+++ b/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py
@@ -232,6 +232,7 @@ def _get_latest_version_github(package, extension, current_version, target):
 
 FETCHERS = {
     'fetchFromGitHub'   :   _get_latest_version_github,
+    'fetchFromPyPI'     :   _get_latest_version_pypi,
     'fetchPypi'         :   _get_latest_version_pypi,
     'fetchurl'          :   _get_latest_version_pypi,
 }
@@ -263,11 +264,11 @@ def _determine_extension(text, fetcher):
     """Determine what extension is used in the expression.
 
     If we use:
-    - fetchPypi, we check if format is specified.
+    - fetchFromPyPI or fetchPypi, we check if format is specified.
     - fetchurl, we determine the extension from the url.
     - fetchFromGitHub we simply use `.tar.gz`.
     """
-    if fetcher == 'fetchPypi':
+    if fetcher == 'fetchFromPyPI' or fetcher == 'fetchPypi' :
         try:
             src_format = _get_unique_value('format', text)
         except ValueError as e:
