From: "Raphael Megzari" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/38] Update pkgs/build-support/setup-hooks/move-docs.sh: remove quote in conditional
Date: Tue, 22 Jun 2021 01:33:26 +0000
Message-ID: <127736.patch.60f0daf072a5@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736/commits/60f0daf072a586b232050a253f6a00a4cf4fc39f
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/build-support/setup-hooks/move-docs.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/move-docs.sh b/pkgs/build-support/setup-hooks/move-docs.sh
index 9e1bc26cdf12..965c16be2f62 100644
--- a/pkgs/build-support/setup-hooks/move-docs.sh
+++ b/pkgs/build-support/setup-hooks/move-docs.sh
@@ -6,7 +6,7 @@ preFixupHooks+=(_moveToShare)
 
 _moveToShare() {
     forceShare=${forceShare:=man doc info}
-    if [[ -z "$forceShare" || -z "$out" ]]; then return; fi
+    if [[ -z $forceShare || -z $out ]]; then return; fi
 
     for d in $forceShare; do
         if [ -d "$out/$d" ]; then
