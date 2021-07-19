From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: conservative dynamic undefined variables
Date: Mon, 19 Jul 2021 07:04:11 +0000
Message-ID: <130608.patch.69d0c465af52@nixpkgs.nixlore.dev>
In-Reply-To: <130608@nixpkgs.nixlore.dev>
References: <130608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130608/commits/69d0c465af5224ee788beec968d460db860a1d74
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/bintools-wrapper/setup-hook.sh | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/setup-hook.sh b/pkgs/build-support/bintools-wrapper/setup-hook.sh
index 7e9547b96c25..6d452f9a8ffa 100644
--- a/pkgs/build-support/bintools-wrapper/setup-hook.sh
+++ b/pkgs/build-support/bintools-wrapper/setup-hook.sh
@@ -12,9 +12,11 @@ bintoolsWrapper_addLDVars () {
     # See ../setup-hooks/role.bash
     local role_post
     getHostRoleEnvHook
+    local var_name=NIX_LDFLAGS${role_post}
 
     if [[ -d "$1/lib64" && ! -L "$1/lib64" ]]; then
-        export NIX_LDFLAGS${role_post}+=" -L$1/lib64"
+        eval "$var_name=\"${!var_name:-} -L$1/lib64\""
+        export "${var_name?}"
     fi
 
     if [[ -d "$1/lib" ]]; then
@@ -24,7 +26,8 @@ bintoolsWrapper_addLDVars () {
         # directories and bloats the size of the environment variable space.
         local -a glob=( $1/lib/lib* )
         if [ "${#glob[*]}" -gt 0 ]; then
-            export NIX_LDFLAGS${role_post}+=" -L$1/lib"
+            eval "$var_name=\"${!var_name:-} -L$1/lib\""
+            export "${var_name?}"
         fi
     fi
 }
