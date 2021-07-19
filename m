From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: regex fixes
Date: Mon, 19 Jul 2021 06:17:00 +0000
Message-ID: <130604.patch.8c7f2503bb33@nixpkgs.nixlore.dev>
In-Reply-To: <130604@nixpkgs.nixlore.dev>
References: <130604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130604/commits/8c7f2503bb33d25bece6e22f75f7996e2860643a
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/multiple-outputs.sh | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
index bfa47e3b20e1..f18dc079530a 100644
--- a/pkgs/build-support/setup-hooks/multiple-outputs.sh
+++ b/pkgs/build-support/setup-hooks/multiple-outputs.sh
@@ -54,15 +54,16 @@ _multioutConfig() {
     #   and reordering would cause more trouble than worth.
     if [ -z "$shareDocName" ]; then
         local confScript="$configureScript"
-        if [ -z "$confScript" ] && [ -x ./configure ]; then
+        if [[ -z "$confScript" && -x ./configure ]]; then
             confScript=./configure
         fi
-        if [ -f "$confScript" ]; then
-            local shareDocName="$(sed -n "s/^PACKAGE_TARNAME='\(.*\)'$/\1/p" < "$confScript")"
+        if [[ -f "$confScript" ]]; then
+            local shareDocName
+            shareDocName="$(sed -n "s/^PACKAGE_TARNAME='\(.*\)'$/\1/p" < "$confScript")"
         fi
-                                    # PACKAGE_TARNAME sometimes contains garbage.
-        if [ -z "$shareDocName" ] || echo "$shareDocName" | grep -q '[^a-zA-Z0-9_-]'; then
-            shareDocName="$(echo "$name" | sed 's/-[^a-zA-Z].*//')"
+        # PACKAGE_TARNAME sometimes contains garbage.
+        if [[ -z "$shareDocName" || ! $shareDocName =~ ^[a-zA-Z0-9_-]+$ ]]; then
+            shareDocName="${name//-[^a-zA-Z].*/}"
         fi
     fi
 
