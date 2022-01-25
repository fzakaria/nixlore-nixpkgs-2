From: "Antoine Viallon" <antoine@lesviallon.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix: allow to define nix.extraConfig as a set
Date: Tue, 25 Jan 2022 10:24:15 +0000
Message-ID: <156682.patch.6cc391ead969@nixpkgs.nixlore.dev>
In-Reply-To: <156682@nixpkgs.nixlore.dev>
References: <156682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156682/commits/6cc391ead9699a3d03c2e7fc001e8b494bea7981
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-daemon.nix | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index 869feb05eb7b..e055e75319c8 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -29,9 +29,24 @@ let
 
   nixbldUsers = listToAttrs (map makeNixBuildUser (range 1 cfg.nrBuildUsers));
 
+  makeNixConfigValue = value:
+    if value == true then "true"
+    else if value == false then "false"
+    else if isList value then (toString value)
+    else generators.mkValueStringDefault { } value;
+
+  makeNixConfig = settings: (generators.toKeyValue {
+    listsAsDuplicateKeys = false;
+    mkKeyValue = generators.mkKeyValueDefault {
+      mkValueString = makeNixConfigValue;
+    } " = ";
+  } settings);
+
+  convertedExtraOptions = if (isAttrs cfg.extraOptions) then (makeNixConfig cfg.extraOptions) else cfg.extraOptions;
+
   nixConf =
     assert versionAtLeast nixVersion "2.2";
-    pkgs.runCommand "nix.conf" { preferLocalBuild = true; extraOptions = cfg.extraOptions; } (
+    pkgs.runCommand "nix.conf" { preferLocalBuild = true; extraOptions = convertedExtraOptions; } (
       ''
         cat > $out <<END
         # WARNING: this file is generated from the nix.* options in
@@ -168,13 +183,13 @@ in
       };
 
       extraOptions = mkOption {
-        type = types.lines;
+        type = types.either types.lines types.attrs;
         default = "";
         example = ''
           keep-outputs = true
           keep-derivations = true
         '';
-        description = "Additional text appended to <filename>nix.conf</filename>.";
+        description = "Additional options appended to <filename>nix.conf</filename>.";
       };
 
       distributedBuilds = mkOption {
