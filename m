From: "David Arnold" <david.arnold@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python/hooks: fix python-relax-deps-hook
Date: Sun, 09 Jul 2023 20:13:35 +0000
Message-ID: <242529.patch.7609dca53dde@nixpkgs.nixlore.dev>
In-Reply-To: <242529@nixpkgs.nixlore.dev>
References: <242529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242529/commits/7609dca53ddeac741ca4b16fce9f9880779cf213
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/python-relax-deps-hook.sh       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh b/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh
index 31bdec914f69..3558920143c0 100644
--- a/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh
@@ -83,7 +83,7 @@ pythonRelaxDepsHook() {
     local -r metadata_file="$unpack_dir/$pkg_name/$pkg_name.dist-info/METADATA"
 
     # We generally shouldn't have multiple wheel files, but let's be safer here
-    for wheel in "$pkg_name"*".whl"; do
+    while IFS= read -r -d '' wheel; do
         @pythonInterpreter@ -m wheel unpack --dest "$unpack_dir" "$wheel"
         rm -rf "$wheel"
 
@@ -96,7 +96,7 @@ pythonRelaxDepsHook() {
         fi
 
         @pythonInterpreter@ -m wheel pack "$unpack_dir/$pkg_name"
-    done
+    done <   <(find . -type f -name "$pkg_name*.whl" -print0)
 
     # Remove the folder since it will otherwise be in the dist output.
     rm -rf "$unpack_dir"
