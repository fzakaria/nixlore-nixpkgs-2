From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib/types: Use map instead of imap1 in submoduleWith
Date: Tue, 14 Jun 2022 15:11:54 +0000
Message-ID: <177656.patch.d4a84aeecaa7@nixpkgs.nixlore.dev>
In-Reply-To: <177656@nixpkgs.nixlore.dev>
References: <177656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177656/commits/d4a84aeecaa765022a03c3ec03d214b93f46e804
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index 977dd313cf86..4af75a3d6423 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -580,7 +580,7 @@ rec {
       let
         inherit (lib.modules) evalModules;
 
-        allModules = defs: imap1 (n: { value, file }:
+        allModules = defs: map ({ value, file }:
           if isAttrs value && shorthandOnlyDefinesConfig
           then { _file = file; config = value; }
           else { _file = file; imports = [ value ]; }
