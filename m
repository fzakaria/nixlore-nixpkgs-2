From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wrapGNUstepAppsHook: add every output to the runtime prefixes
Date: Sun, 13 Dec 2026 22:18:01 +0000
Message-ID: <602078.patch.d5bc2dfe4f6e@nixpkgs.nixlore.dev>
In-Reply-To: <602078@nixpkgs.nixlore.dev>
References: <602078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602078/commits/d5bc2dfe4f6e27ffacb99962a7486535548c3e29
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/wr/wrapGNUstepAppsHook/wrapGNUstepAppsHook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wr/wrapGNUstepAppsHook/wrapGNUstepAppsHook.sh b/pkgs/by-name/wr/wrapGNUstepAppsHook/wrapGNUstepAppsHook.sh
index d448fe29674c..48b16dd33aa8 100644
--- a/pkgs/by-name/wr/wrapGNUstepAppsHook/wrapGNUstepAppsHook.sh
+++ b/pkgs/by-name/wr/wrapGNUstepAppsHook/wrapGNUstepAppsHook.sh
@@ -68,7 +68,7 @@ if [[ -z "${__nix_wrapGNUstepAppsHook-}" ]]; then
 
         gnustepRuntimePrefixes=()
 
-        for output in ${outputs:-out}; do
+        for output in $(getAllOutputNames); do
             gnustepRuntimePrefixes+=("${!output}")
         done
 
