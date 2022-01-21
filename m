From: "Jules Aguillon" <jules@j3s.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] types.singleLineStr: Disallow \r
Date: Fri, 21 Jan 2022 16:44:09 +0000
Message-ID: <156073.patch.03dc83a53c37@nixpkgs.nixlore.dev>
In-Reply-To: <156073@nixpkgs.nixlore.dev>
References: <156073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156073/commits/03dc83a53c378d599b4aa8ace558f2b29de02fdf
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f25a13212be9bd716db9420a59cb74ecab02937a)
---
 lib/types.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 0e702fb2f2ed..18e95caaee84 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -302,9 +302,8 @@ rec {
 
     singleLineStr = mkOptionType {
       name = "singleLineStr";
-      description = "string that doesn't contain '\\n'";
-      check = x: str.check x && !(lib.hasInfix "\n" x);
-      inherit (str) merge;
+      description = "string that doesn't contain [\\n\\r]";
+      inherit (strMatching "[^\n\r]*") check merge;
     };
 
     strMatching = pattern: mkOptionType {
