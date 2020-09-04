From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] lib/generators.toPretty: Only quote attribute names if necessary
Date: Fri, 04 Sep 2020 16:24:24 +0000
Message-ID: <97133.patch.0f6231702fc1@nixpkgs.nixlore.dev>
In-Reply-To: <97133@nixpkgs.nixlore.dev>
References: <97133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97133/commits/0f6231702fc1ccde0130bcbf297ff415d17b06d8
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 2 +-
 lib/tests/misc.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index abd237eb7d37..800ef5be4fcd 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -227,7 +227,7 @@ rec {
       else "{ "
           + libStr.concatStringsSep " " (libAttr.mapAttrsToList
               (name: value:
-                "${toPretty args name} = ${toPretty args value};") v)
+                "${libStr.escapeNixIdentifier name} = ${toPretty args value};") v)
         + " }"
     else if isFunction v then
       let fna = lib.functionArgs v;
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index b066f577f323..7d7380e8b74b 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -469,7 +469,7 @@ runTests {
       function = "<λ>";
       functionArgs = "<λ:{(arg),foo}>";
       list = "[ 3 4 ${function} [ false ] ]";
-      attrs = "{ \"foo\" = null; \"foo bar\" = \"baz\"; }";
+      attrs = "{ foo = null; \"foo bar\" = \"baz\"; }";
       drv = "<δ:test>";
     };
   };
