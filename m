From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildLuarocksPackage: pass every makeWrapperArgs element to wrapProgram
Date: Sun, 13 Dec 2026 05:45:37 +0000
Message-ID: <601705.patch.8688719448e2@nixpkgs.nixlore.dev>
In-Reply-To: <601705@nixpkgs.nixlore.dev>
References: <601705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601705/commits/8688719448e2a626c8dd84bd8dec289ca8934a94
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/lua-5/wrap.sh | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/wrap.sh b/pkgs/development/interpreters/lua-5/wrap.sh
index 6ac752289c39..47f0e6e5c9d0 100644
--- a/pkgs/development/interpreters/lua-5/wrap.sh
+++ b/pkgs/development/interpreters/lua-5/wrap.sh
@@ -53,8 +53,13 @@ wrapLuaProgramsIn() {
 
     # Add any additional arguments provided by makeWrapperArgs
     # argument to buildLuaPackage.
-    # makeWrapperArgs
-    local -a user_args="($makeWrapperArgs)"
+    # We need to support both the case when makeWrapperArgs
+    # is an array and a IFS-separated string.
+    if [[ "${makeWrapperArgs+defined}" == "defined" && "$(declare -p makeWrapperArgs)" =~ ^'declare -a makeWrapperArgs=' ]]; then
+      local -a user_args=("${makeWrapperArgs[@]}")
+    else
+      local -a user_args="(${makeWrapperArgs:-})"
+    fi
     local -a wrapProgramArgs=("${wrap_args[@]}" "${user_args[@]}")
 
     # see setup-hooks/make-wrapper.sh
