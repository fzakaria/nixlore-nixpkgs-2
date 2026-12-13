From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarnBuildHook: pass every element of yarnBuildFlags
Date: Sun, 13 Dec 2026 22:17:40 +0000
Message-ID: <602074.patch.c35c01488db9@nixpkgs.nixlore.dev>
In-Reply-To: <602074@nixpkgs.nixlore.dev>
References: <602074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602074/commits/c35c01488db9ab0f399bf7dbfb4fbe6fbe73ee46
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/build-support/node/fetch-yarn-deps/yarn-build-hook.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/node/fetch-yarn-deps/yarn-build-hook.sh b/pkgs/build-support/node/fetch-yarn-deps/yarn-build-hook.sh
index 947aa1736b6f..bf0a567d5624 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/yarn-build-hook.sh
+++ b/pkgs/build-support/node/fetch-yarn-deps/yarn-build-hook.sh
@@ -13,7 +13,9 @@ yarnBuildHook() {
             for Nodejs related tools.
     fi
 
-    yarn --offline "$yarnBuildScript" $yarnBuildFlags
+    local -a flagsArray=()
+    concatTo flagsArray yarnBuildFlags
+    yarn --offline "$yarnBuildScript" "${flagsArray[@]}"
 
     echo "finished yarnBuildHook"
     runHook postBuild
