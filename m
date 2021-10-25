From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/35] autopatchelf: add nullglob
Date: Mon, 25 Oct 2021 13:45:18 +0000
Message-ID: <142860.patch.bd8230d03dba@nixpkgs.nixlore.dev>
In-Reply-To: <142860@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860/commits/bd8230d03dba90d9be0c34e8e1391f7f7f8dc5ca
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/auto-patchelf.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
index c6801d08e024..5a29f6414796 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf.sh
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.sh
@@ -89,9 +89,13 @@ populateCacheForDep() {
 
             local soname="${found%.so*}"
             local foundso=
+            shopt -u failglob
+            shopt -s nullglob
             for foundso in "$rpathElem/$soname".so*; do
                 addToDepCache "$foundso"
             done
+            shopt -u nullglob
+            shopt -s failglob
 
             # Found in this element of the rpath, no need to check others.
             if [ -n "$foundso" ]; then
