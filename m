From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixes
Date: Tue, 27 Dec 2022 00:55:31 +0000
Message-ID: <207893.patch.a1c51047cfcb@nixpkgs.nixlore.dev>
In-Reply-To: <207893@nixpkgs.nixlore.dev>
References: <207893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207893/commits/a1c51047cfcbc11eb65a4b75659972897cb69419
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/generate-ld-cache.sh | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/generate-ld-cache.sh b/pkgs/build-support/setup-hooks/generate-ld-cache.sh
index f0fe4e53e592..51e60181d178 100644
--- a/pkgs/build-support/setup-hooks/generate-ld-cache.sh
+++ b/pkgs/build-support/setup-hooks/generate-ld-cache.sh
@@ -8,8 +8,6 @@ generateLDCache() {
 
     echo "generating LD cache for ELF executables in $dir"
 
-    declare -a libDirs
-
     local i
     while IFS= read -r -d $'\0' i; do
         if [[ "$i" =~ .build-id ]]; then continue; fi
