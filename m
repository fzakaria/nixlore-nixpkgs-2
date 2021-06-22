From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/38] multiple-outputs.sh: remove grep from combined conditional
Date: Tue, 22 Jun 2021 01:33:21 +0000
Message-ID: <127736.patch.62c1f338f41d@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736/commits/62c1f338f41d8c61b2656d1c5d2e011643dff8a5
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/setup-hooks/multiple-outputs.sh | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
index babcd7cdd6cd..91f056cc89bd 100644
--- a/pkgs/build-support/setup-hooks/multiple-outputs.sh
+++ b/pkgs/build-support/setup-hooks/multiple-outputs.sh
@@ -48,22 +48,25 @@ _overrideFirst outputInfo "info" "$outputBin"
 
 # Add standard flags to put files into the desired outputs.
 _multioutConfig() {
-    if [ "$outputs" = "out" ] || [ -z "${setOutputFlags-1}" ]; then return; fi;
+    if [[ "$outputs" = "out" || -z "${setOutputFlags-1}" ]]; then
+        return
+    fi
 
     # try to detect share/doc/${shareDocName}
     # Note: sadly, $configureScript detection comes later in configurePhase,
     #   and reordering would cause more trouble than worth.
     if [ -z "$shareDocName" ]; then
         local confScript="$configureScript"
-        if [ -z "$confScript" ] && [ -x ./configure ]; then
+        if [[ -z "$confScript" && -x ./configure ]]; then
             confScript=./configure
         fi
         if [ -f "$confScript" ]; then
             local shareDocName="$(sed -n "s/^PACKAGE_TARNAME='\(.*\)'$/\1/p" < "$confScript")"
-        fi
-                                    # PACKAGE_TARNAME sometimes contains garbage.
-        if [ -z "$shareDocName" ] || echo "$shareDocName" | grep -q '[^a-zA-Z0-9_-]'; then
-            shareDocName="$(echo "$name" | sed 's/-[^a-zA-Z].*//')"
+            # PACKAGE_TARNAME sometimes contains garbage.
+            # verify that shareDocName contains only valid characters
+            if ! [[ $shareDocName =~ ^[a-zA-Z0f9_-]+$ ]]; then
+                shareDocName="$(echo "$name" | sed 's/-[^a-zA-Z].*//')"
+            fi
         fi
     fi
 
