From: "Emil \"AngryAnt\" Johansen" <git@eej.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.toPlist: support for path values
Date: Mon, 27 Mar 2023 14:35:08 +0000
Message-ID: <223407.patch.03ceb367b77c@nixpkgs.nixlore.dev>
In-Reply-To: <223407@nixpkgs.nixlore.dev>
References: <223407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223407/commits/03ceb367b77c88d99d31af840b15b06b1ee44428
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/generators.nix b/lib/generators.nix
index 4357a0353398..72c66a0bc728 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -355,6 +355,7 @@ rec {
   # PLIST handling
   toPlist = {}: v: let
     isFloat = builtins.isFloat or (x: false);
+    isPath = x: builtins.typeOf x == "path";
     expr = ind: x:  with builtins;
       if x == null  then "" else
       if isBool x   then bool ind x else
@@ -362,6 +363,7 @@ rec {
       if isString x then str ind x else
       if isList x   then list ind x else
       if isAttrs x  then attrs ind x else
+      if isPath x   then str ind (toString x) else
       if isFloat x  then float ind x else
       abort "generators.toPlist: should never happen (v = ${v})";
 
