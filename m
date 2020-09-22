From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lib/generators.toPretty: Add error context when recursing
Date: Tue, 22 Sep 2020 16:42:18 +0000
Message-ID: <98477.patch.9654e8c468b5@nixpkgs.nixlore.dev>
In-Reply-To: <98477@nixpkgs.nixlore.dev>
References: <98477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98477/commits/9654e8c468b5ffa1eab7c5627c1884c47475e97b
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index 55713fbb2d42..9a8c1d4d5f56 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -237,7 +237,10 @@ rec {
       if v == [] then "[ ]"
       else if recursionLimit != null && depth >= recursionLimit then "[ ... ]"
       else "[" + introSpace
-        + libStr.concatMapStringsSep introSpace (go (depth + 1)) v
+        + libStr.concatStringsSep introSpace (lib.imap0 (n: value:
+            builtins.addErrorContext "while lib.generators.toPretty descended into list index `${toString n}'"
+            (go (depth + 1) value)
+          ) v)
         + outroSpace + "]"
     else if isFunction v then
       let fna = lib.functionArgs v;
@@ -257,6 +260,7 @@ rec {
       else "{" + introSpace
           + libStr.concatStringsSep introSpace (libAttr.mapAttrsToList
               (name: value:
+                builtins.addErrorContext "while lib.generators.toPretty descended into the `${name}' attribute"
                 "${libStr.escapeNixIdentifier name} = ${go (depth + 1) value};") v)
         + outroSpace + "}"
     else abort "generators.toPretty: should never happen (v = ${v})";
