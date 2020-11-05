From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] Python wrap.sh: remove unused createBuildInputsPth
Date: Thu, 05 Nov 2020 17:48:25 +0000
Message-ID: <102949.patch.9a2d7fb7f18e@nixpkgs.nixlore.dev>
In-Reply-To: <102949@nixpkgs.nixlore.dev>
References: <102949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102949/commits/9a2d7fb7f18e229be726038936cf498e73c9a632
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Long ago we used pth files for finding Python dependencies. Around the
time we changed to the wheel builder that feature was no longer used.
---
 pkgs/development/interpreters/python/wrap.sh | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/development/interpreters/python/wrap.sh b/pkgs/development/interpreters/python/wrap.sh
index f10ba003432b..a21c657f9a49 100644
--- a/pkgs/development/interpreters/python/wrap.sh
+++ b/pkgs/development/interpreters/python/wrap.sh
@@ -121,19 +121,3 @@ _addToPythonPath() {
         done
     fi
 }
-
-createBuildInputsPth() {
-    local category="$1"
-    local inputs="$2"
-    if [ foo"$inputs" != foo ]; then
-        for x in $inputs; do
-            if $(echo -n $x |grep -q python-recursive-pth-loader); then
-                continue
-            fi
-            if test -d "$x"/@sitePackages@; then
-                echo $x/@sitePackages@ \
-                    >> "$out"/@sitePackages@/${name}-nix-python-$category.pth
-            fi
-        done
-    fi
-}
