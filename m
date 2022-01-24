From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] lib.modules: Remove redundant fixupOptionType in option injection
Date: Mon, 24 Jan 2022 15:05:48 +0000
Message-ID: <156533.patch.6b077c47ff14@nixpkgs.nixlore.dev>
In-Reply-To: <156533@nixpkgs.nixlore.dev>
References: <156533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156533/commits/6b077c47ff14cb9a4a8f5cb8986fa83ff626c732
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index cc045391fcb1..470e3818820f 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -527,7 +527,7 @@ rec {
               #  d. magically combine (a) and (c).
               # All of the above are merely syntax sugar though.
               then
-                let opt = fixupOptionType loc (mergeOptionDecls loc (map optionTreeToOption decls));
+                let opt = mergeOptionDecls loc (map optionTreeToOption decls);
                 in {
                   matchedOptions = evalOptionValue loc opt defns';
                   unmatchedDefns = [];
