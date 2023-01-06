From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] Use newlines for multiple roots error
Date: Fri, 06 Jan 2023 20:50:09 +0000
Message-ID: <209375.patch.8f094bc390ec@nixpkgs.nixlore.dev>
In-Reply-To: <209375@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375/commits/8f094bc390ec44b32d2bff750a168985a5024921
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/path/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/lib/path/default.nix b/lib/path/default.nix
index a0ae6a1a6bf3..1b8c51001d24 100644
--- a/lib/path/default.nix
+++ b/lib/path/default.nix
@@ -197,7 +197,11 @@ in /* No rec! Add dependencies on this file at the top. */ {
           trigger = foldl'
             (skip: path:
               if path.root == firstPath.root then skip
-              else throw "lib.path.difference: Path ${firstPath.name} = ${toString firstPath.value} (root ${toString firstPath.root}) has a different filesystem root than path ${toString path.name} = ${toString path.value} (root ${toString path.root})")
+              else throw ''
+                lib.path.difference: Filesystem roots must be the same for all paths, but paths with different roots were given:
+                  ${firstPath.name} = ${toString firstPath.value} (root ${toString firstPath.root})
+                  ${toString path.name} = ${toString path.value} (root ${toString path.root})''
+            )
             null
             deconstructedPaths;
           fallbackAbort =
