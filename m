From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: conservative undefined dynamic variables
Date: Fri, 23 Jul 2021 03:06:04 +0000
Message-ID: <131163.patch.dbed2627823e@nixpkgs.nixlore.dev>
In-Reply-To: <131163@nixpkgs.nixlore.dev>
References: <131163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131163/commits/dbed2627823e78d344315c4f6faf3a97641cac96
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/setup-hook.sh | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/setup-hook.sh b/pkgs/build-support/cc-wrapper/setup-hook.sh
index 6a913cc4eac7..a66eaf9ffb97 100644
--- a/pkgs/build-support/cc-wrapper/setup-hook.sh
+++ b/pkgs/build-support/cc-wrapper/setup-hook.sh
@@ -66,14 +66,19 @@
 ccWrapper_addCVars () {
     # See ../setup-hooks/role.bash
     local role_post
+    local varName
     getHostRoleEnvHook
 
     if [ -d "$1/include" ]; then
-        export NIX_CFLAGS_COMPILE${role_post}+=" -isystem $1/include"
+        varName=NIX_CFLAGS_COMPILE${role_post}
+        eval "$varName=\"${!varName:-} -isystem $1/include\""
+        export "${varName?}"
     fi
 
     if [ -d "$1/Library/Frameworks" ]; then
-        export NIX_CFLAGS_COMPILE${role_post}+=" -iframework $1/Library/Frameworks"
+        varName=NIX_CFLAGS_COMPILE${role_post}
+        eval "$varName=\"${!varName:-} -iframework $1/Library/Frameworks\""
+        export "${varName?}"
     fi
 }
 
