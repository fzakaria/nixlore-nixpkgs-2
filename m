From: "Eirik Nygaard" <eirik@ngrd.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Reapply suggestions from code review
Date: Sat, 22 Jan 2022 18:01:11 +0000
Message-ID: <156185.patch.7af99c286c15@nixpkgs.nixlore.dev>
In-Reply-To: <156185@nixpkgs.nixlore.dev>
References: <156185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156185/commits/7af99c286c154b0b43d7927730ed564f33faf3eb
X-GitHub-Login: ean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/locate.nix | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
index 26c6683be837..66a49b0b888f 100644
--- a/nixos/modules/misc/locate.nix
+++ b/nixos/modules/misc/locate.nix
@@ -11,13 +11,8 @@ let
 in
 {
   imports = [
-    (mkRenamedOptionModule [ "services" "locate" "period" ] [
-      "services"
-      "locate"
-      "interval"
-    ])
-    (mkRemovedOptionModule [ "services" "locate" "includeStore" ]
-      "Use services.locate.prunePaths")
+    (mkRenamedOptionModule [ "services" "locate" "period" ] [ "services" "locate" "interval" ])
+    (mkRemovedOptionModule [ "services" "locate" "includeStore" ] "Use services.locate.prunePaths")
   ];
 
   options.services.locate = with types; {
@@ -269,8 +264,7 @@ in
             toFlags = x:
               optional (cfg.${x} != [ ])
                 "--${lib.toLower x} '${concatStringsSep " " cfg.${x}}'";
-            args =
-              concatLists (map toFlags [ "pruneFS" "pruneNames" "prunePaths" ]);
+            args = concatLists (map toFlags [ "pruneFS" "pruneNames" "prunePaths" ]);
           in
           ''
             exec ${cfg.locate}/bin/updatedb \
@@ -280,10 +274,7 @@ in
           ''
         else ''
           exec ${cfg.locate}/bin/updatedb \
-            ${
-              optionalString (cfg.localuser != null && !isMorPLocate)
-              "--localuser=${cfg.localuser}"
-            } \
+            ${optionalString (cfg.localuser != null && !isMorPLocate) "--localuser=${cfg.localuser}"} \
             --output=${toString cfg.output} ${concatStringsSep " " cfg.extraFlags}
         '';
       environment = optionalAttrs (!isMorPLocate) {
