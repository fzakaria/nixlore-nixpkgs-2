From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] fetchPythonRequirements: enforce targetSystem arg
Date: Sat, 01 May 2021 19:25:09 +0000
Message-ID: <121425.patch.4ecd8cbad23f@nixpkgs.nixlore.dev>
In-Reply-To: <121425@nixpkgs.nixlore.dev>
References: <121425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121425/commits/4ecd8cbad23f66fb96ff27436cf3abe381c4e22d
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/fetch-python-requirements.nix          | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/interpreters/python/fetch-python-requirements.nix b/pkgs/development/interpreters/python/fetch-python-requirements.nix
index 4dcc6d1c0cd2..34fffe45f1ee 100644
--- a/pkgs/development/interpreters/python/fetch-python-requirements.nix
+++ b/pkgs/development/interpreters/python/fetch-python-requirements.nix
@@ -39,12 +39,13 @@ let
     # for reference see: https://pip.pypa.io/en/stable/cli/pip_download/
     pipFlags ? [],
 
-    # For non-binary downloads, the targetSystem must be a constant.
-    # Do not pass `stdenv.targetPlatform.system` or `builtins.currentSystem`.
-    # This prevents the fetcher from being executed on the wrong platform.
-    targetSystem ?
-      if onlyBinary then stdenv.targetPlatform.system
-      else throw "'targetSystem' must be specified if 'onlyBinary' = false",
+    # Throw an error by default to warn the user about the correct usage
+    targetSystem ? throw ''
+      'targetSystem' must be specified for fetchPythonRequirements.
+      Pass only a constant string like for example "x86_64-linux".
+      Do not pass `stdenv.targetPlatform.system` or `builtins.currentSystem`.
+      This prevents the fetcher from being executed on the wrong platform.
+    '',
   }:
 
     # specifying `--platform` for pip download is only allowed in combination with `--only-binary :all:`
@@ -98,7 +99,7 @@ let
       #   "$out/werkzeug" will point to "$out/Werkzeug-0.14.1-py2.py3-none-any.whl"
       self = stdenv.mkDerivation {
 
-        name = "multiple-pypi-packages";
+        name = "python-sources-${targetSystem}";
 
         outputHashMode = "recursive";
         outputHashAlgo = "sha256";
