From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] element-web: warn about obsolete feature-flags
Date: Fri, 21 Aug 2020 18:05:34 +0000
Message-ID: <95916.patch.477c36e0c312@nixpkgs.nixlore.dev>
In-Reply-To: <95916@nixpkgs.nixlore.dev>
References: <95916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95916/commits/477c36e0c3123f3c43915ca2b36fd4fd952c4ff1
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../element/element-web.nix                   | 26 ++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/element/element-web.nix b/pkgs/applications/networking/instant-messengers/element/element-web.nix
index 22631d59acc2..4e2bd1e769fd 100644
--- a/pkgs/applications/networking/instant-messengers/element/element-web.nix
+++ b/pkgs/applications/networking/instant-messengers/element/element-web.nix
@@ -8,7 +8,31 @@ let
     disable_guests = true; # disable automatic guest account registration at matrix.org
     piwik = false; # disable analytics
   };
-  configOverrides = writeText "element-config-overrides.json" (builtins.toJSON (noPhoningHome // conf));
+
+  opts = with lib;
+    let
+      removed = { "features" = [ "feature_irc_ui" "feature_state_counters" "feature_font_scaling" ]; };
+    in mapAttrs
+      (name: value: let
+        attrs = attrNames value;
+        handler = if all (o: !(elem o attrs)) (removed.${name} or [])
+          then id
+          else warn ''
+            Please note that the following feature-flags were removed in `element-web` 1.7 (formerly known
+            as `riot-web`) and are now available by default:
+
+            - ${concatStringsSep "- " (flatten (mapAttrsToList (
+              k: v: map (n: "${k}.${n}\n") v
+            ) removed))}
+
+            For further upgrade-instructions please read the changelog:
+
+              https://github.com/vector-im/riot-web/blob/develop/CHANGELOG.md#changes-in-171-2020-07-16
+          '';
+      in handler value)
+      (noPhoningHome // conf);
+
+  configOverrides = writeText "element-config-overrides.json" (builtins.toJSON opts);
 
 in stdenv.mkDerivation rec {
   pname = "element-web";
