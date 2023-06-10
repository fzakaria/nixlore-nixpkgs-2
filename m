From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sublime-music: 0.11.16 -> 0.12.0
Date: Sat, 10 Jun 2023 19:22:11 +0000
Message-ID: <237090.patch.c83276f1e62e@nixpkgs.nixlore.dev>
In-Reply-To: <237090@nixpkgs.nixlore.dev>
References: <237090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237090/commits/c83276f1e62ed919cbd01def21fa36eb05163bdb
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sumner Evans <me@sumnerevans.com>
---
 .../audio/sublime-music/default.nix           | 30 +++++--------------
 1 file changed, 8 insertions(+), 22 deletions(-)

diff --git a/pkgs/applications/audio/sublime-music/default.nix b/pkgs/applications/audio/sublime-music/default.nix
index e6dcb86eb948..7004842f5dff 100644
--- a/pkgs/applications/audio/sublime-music/default.nix
+++ b/pkgs/applications/audio/sublime-music/default.nix
@@ -1,5 +1,4 @@
 { lib
-, fetchFromGitLab
 , fetchFromGitHub
 , python3
 , gobject-introspection
@@ -33,37 +32,24 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "sublime-music";
-  version = "0.11.16";
-  format = "pyproject";
+  version = "0.12.0";
+  format = "flit";
 
-  src = fetchFromGitLab {
+  src = fetchFromGitHub {
     owner = "sublime-music";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-n77mTgElwwFaX3WQL8tZzbkPwnsyQ08OW9imSOjpBlg=";
+    hash = "sha256-FPzeFqDOcaiariz7qJwz6P3Wd+ZDxNP57uj+ptMtEyM=";
   };
 
   nativeBuildInputs = [
     gobject-introspection
     wrapGAppsHook
-  ] ++ (with python.pkgs; [
-    poetry-core
-    pythonRelaxDepsHook
-  ]);
-
-  # Can be removed in later versions (probably > 0.11.16)
-  pythonRelaxDeps = [
-    "deepdiff"
-    "python-mpv"
   ];
 
   postPatch = ''
     sed -i "/--cov/d" setup.cfg
     sed -i "/--no-cov-on-fail/d" setup.cfg
-    # https://github.com/sublime-music/sublime-music/pull/370
-    # Can be removed in later versions (probably > 0.11.16)
-    substituteInPlace pyproject.toml \
-      --replace 'python-Levenshtein = "^0.12.0"' 'Levenshtein = ">0.12.0"'
   '';
 
   buildInputs = [
@@ -76,20 +62,20 @@ python.pkgs.buildPythonApplication rec {
 
   propagatedBuildInputs = with python.pkgs; [
     bleach
+    bottle
     dataclasses-json
     deepdiff
-    fuzzywuzzy
+    levenshtein
     mpv
     peewee
+    pychromecast
     pygobject3
-    levenshtein
     python-dateutil
     requests
     semver
+    thefuzz
   ]
-  ++ lib.optional chromecastSupport pychromecast
   ++ lib.optional keyringSupport keyring
-  ++ lib.optional serverSupport bottle
   ;
 
   nativeCheckInputs = with python.pkgs; [
