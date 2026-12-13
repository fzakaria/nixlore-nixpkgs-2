From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copyPkgconfigItems: copy every element of pkgconfigItems
Date: Sun, 13 Dec 2026 22:18:58 +0000
Message-ID: <602089.patch.d6c5c1a79a94@nixpkgs.nixlore.dev>
In-Reply-To: <602089@nixpkgs.nixlore.dev>
References: <602089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602089/commits/d6c5c1a79a948fb563dd5b551e1c329a3ac8d3dc
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/build-support/setup-hooks/copy-pkgconfig-items.sh | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/copy-pkgconfig-items.sh b/pkgs/build-support/setup-hooks/copy-pkgconfig-items.sh
index 8c04ec9b5f0e..a47d66eec6c3 100644
--- a/pkgs/build-support/setup-hooks/copy-pkgconfig-items.sh
+++ b/pkgs/build-support/setup-hooks/copy-pkgconfig-items.sh
@@ -28,8 +28,11 @@ copyPkgconfigItems() {
         return
     fi
 
+    local -a pkgconfigItemsArray=()
+    concatTo pkgconfigItemsArray pkgconfigItems
+
     pkgconfigdir="${!outputDev}/lib/pkgconfig"
-    for pkgconfigItem in $pkgconfigItems; do
+    for pkgconfigItem in "${pkgconfigItemsArray[@]}"; do
         if [[ -f "$pkgconfigItem" ]]; then
             substituteAllInPlace "$pkgconfigItem"
             echo "Copying '$pkgconfigItem' into '${pkgconfigdir}'"
