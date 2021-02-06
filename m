From: "Daniel Wilson-Thomas" <daniel@mojotech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] nixos/dunst: Tighten up dunstValue serialization using toJSON
Date: Sat, 06 Feb 2021 06:14:59 +0000
Message-ID: <112100.patch.a839a6763036@nixpkgs.nixlore.dev>
In-Reply-To: <112100@nixpkgs.nixlore.dev>
References: <112100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112100/commits/a839a6763036380a794296b3dd2d8a5088910325
X-GitHub-Login: RocketPuppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

toJSON does what I want here for all cases, simplifiying the logic.
---
 nixos/modules/services/x11/dunst.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/x11/dunst.nix b/nixos/modules/services/x11/dunst.nix
index 7a7c17ec6256..dbf8c322632a 100644
--- a/nixos/modules/services/x11/dunst.nix
+++ b/nixos/modules/services/x11/dunst.nix
@@ -239,14 +239,14 @@ options.services.dunst = {
 config =
   let
     dunstValue = v: with builtins;
-      let err = t: v: abort
-        ("dunstValue: " +
-         "${t} not supported: ${toPretty {} v}");
-      in   if isInt      v then toString v
-      else if isString   v then ''"${v}"''
-      else if true  ==   v then "true"
-      else if false ==   v then "false"
-      else err "this value is" (toString v);
+      let
+        err = t: v: abort
+          ("dunstValue: " +
+           "${t} not supported: ${toPretty {} (toString v)}");
+        isValid = v: any (f: f v) [isInt isString isBool];
+      in if isValid v
+           then toJSON v
+           else err "this value is" v;
     dunstConfig = lib.generators.toINI {
       mkKeyValue = lib.generators.mkKeyValueDefault {
         mkValueString = dunstValue;
