From: "Daniel Wilson-Thomas" <daniel@mojotech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] nixos/dunst: Show user the name of the dunstValue function on error
Date: Sat, 06 Feb 2021 06:14:58 +0000
Message-ID: <112100.patch.6373202046e8@nixpkgs.nixlore.dev>
In-Reply-To: <112100@nixpkgs.nixlore.dev>
References: <112100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112100/commits/6373202046e8f56aa4c011567d32a987fcd40585
X-GitHub-Login: RocketPuppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be misleading to see generators.mkValueStringDefault as the
source of an error in the function for converting dunst values. Thinking
about that more, dunstValueString is a name that I think adds confusion
compared to dunstValue, so I renamed everything to be consistent.
---
 nixos/modules/services/x11/dunst.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/x11/dunst.nix b/nixos/modules/services/x11/dunst.nix
index 32117610ff0d..7a7c17ec6256 100644
--- a/nixos/modules/services/x11/dunst.nix
+++ b/nixos/modules/services/x11/dunst.nix
@@ -238,9 +238,9 @@ options.services.dunst = {
 
 config =
   let
-    dunstValueString = v: with builtins;
+    dunstValue = v: with builtins;
       let err = t: v: abort
-        ("generators.mkValueStringDefault: " +
+        ("dunstValue: " +
          "${t} not supported: ${toPretty {} v}");
       in   if isInt      v then toString v
       else if isString   v then ''"${v}"''
@@ -249,7 +249,7 @@ config =
       else err "this value is" (toString v);
     dunstConfig = lib.generators.toINI {
       mkKeyValue = lib.generators.mkKeyValueDefault {
-        mkValueString = dunstValueString;
+        mkValueString = dunstValue;
       } "=";
     } allOptions;
     allOptions = {
