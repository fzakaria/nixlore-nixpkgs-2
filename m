From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wrapGNUstepAppsHook: keep every element of gnustepWrapperArgs
Date: Sun, 13 Dec 2026 22:18:00 +0000
Message-ID: <602078.patch.cdf805c9769e@nixpkgs.nixlore.dev>
In-Reply-To: <602078@nixpkgs.nixlore.dev>
References: <602078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602078/commits/cdf805c9769e5eb47370c368fdb064975c2fba28
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/wr/wrapGNUstepAppsHook/wrapGNUstepAppsHook.sh | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wr/wrapGNUstepAppsHook/wrapGNUstepAppsHook.sh b/pkgs/by-name/wr/wrapGNUstepAppsHook/wrapGNUstepAppsHook.sh
index 6c5dfbcaef26..d448fe29674c 100644
--- a/pkgs/by-name/wr/wrapGNUstepAppsHook/wrapGNUstepAppsHook.sh
+++ b/pkgs/by-name/wr/wrapGNUstepAppsHook/wrapGNUstepAppsHook.sh
@@ -2,7 +2,10 @@ if [[ -z "${__nix_wrapGNUstepAppsHook-}" ]]; then
     __nix_wrapGNUstepAppsHook=1 # Don't run this hook more than once.
 
     # Inherit arguments given in mkDerivation
-    gnustepWrapperArgs=(${gnustepWrapperArgs-})
+    declare -a _gnustepWrapperArgs=()
+    concatTo _gnustepWrapperArgs gnustepWrapperArgs
+    gnustepWrapperArgs=("${_gnustepWrapperArgs[@]}")
+    unset _gnustepWrapperArgs
 
     # NIX_GNUSTEP_SYSTEM_HEADERS is deliberately missing here: it only matters
     # while compiling and gnustep-base ignores it at run time, so writing it
