From: "Daniel Wilson-Thomas" <daniel@mojotech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] nixos/dunst: Robustly format Dunst config values
Date: Sat, 06 Feb 2021 06:14:54 +0000
Message-ID: <112100.patch.e2dab8869535@nixpkgs.nixlore.dev>
In-Reply-To: <112100@nixpkgs.nixlore.dev>
References: <112100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112100/commits/e2dab886953562f5190fa0de005c4822047c4c00
X-GitHub-Login: RocketPuppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Primarily what's needed here are quoted strings, but each type of value
is included for completeness. This is a modified version of
lib.generators.mkValueStringDefault.
---
 nixos/modules/services/x11/dunst.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/dunst.nix b/nixos/modules/services/x11/dunst.nix
index f806f2acd59d..1bf5f95f66cf 100644
--- a/nixos/modules/services/x11/dunst.nix
+++ b/nixos/modules/services/x11/dunst.nix
@@ -101,7 +101,20 @@ options.services.dunst = {
 
 config =
   let
-    dunstConfig = lib.generators.toINI {} allOptions;
+    dunstValueString = v: with builtins;
+      let err = t: v: abort
+        ("generators.mkValueStringDefault: " +
+         "${t} not supported: ${toPretty {} v}");
+      in   if isInt      v then toString v
+      else if isString   v then ''"${v}"''
+      else if true  ==   v then "true"
+      else if false ==   v then "false"
+      else err "this value is" (toString v);
+    dunstConfig = lib.generators.toINI {
+      mkKeyValue = lib.generators.mkKeyValueDefault {
+        mkValueString = dunstValueString;
+      } "=";
+    } allOptions;
     allOptions = {
       global = cfg.globalConfig;
       shortcut = cfg.shortcutConfig;
