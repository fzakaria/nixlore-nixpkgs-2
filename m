From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/35] auto-patchelf: set nullglob
Date: Mon, 25 Oct 2021 13:44:58 +0000
Message-ID: <142860.patch.50ab8c8ff70a@nixpkgs.nixlore.dev>
In-Reply-To: <142860@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860/commits/50ab8c8ff70aa8dc56922c09669f93e4095c9322
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/auto-patchelf.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
index 4b3a1c5c3909..c6801d08e024 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf.sh
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.sh
@@ -175,7 +175,11 @@ findDependency() {
 
     if [ $depCacheInitialised -eq 0 ]; then
         for lib in "${autoPatchelfLibs[@]}"; do
+            shopt -u failglob
+            shopt -s nullglob
             for so in "$lib/"*.so*; do addToDepCache "$so"; done
+            shopt -u nullglob
+            shopt -s failglob
         done
         depCacheInitialised=1
     fi
