From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] minimal-bootstrap.mes: `replaceExt` -> `stripExt`
Date: Sun, 14 May 2023 18:09:37 +0000
Message-ID: <231894.patch.5b2b3950f066@nixpkgs.nixlore.dev>
In-Reply-To: <231894@nixpkgs.nixlore.dev>
References: <231894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231894/commits/5b2b3950f06612421fcddc72e6812635224090d6
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix
index 494e2133bd5a..9d28de471893 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix
@@ -131,13 +131,13 @@ let
 
   CC = toString ([ cc ] ++ ccArgs);
 
-  replaceExt = ext: source:
+  stripExt = source:
     lib.replaceStrings
       [ ".c" ]
-      [ ext ]
+      [ "" ]
       (builtins.baseNameOf source);
 
-  compile = source: kaem.runCommand (replaceExt "" source) {} ''
+  compile = source: kaem.runCommand (stripExt source) {} ''
     mkdir ''${out}
     cd ''${out}
     ${CC} -c ${srcPrefix}/${source}
