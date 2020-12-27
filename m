From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/spacecookie: add package option
Date: Sun, 27 Dec 2020 23:19:05 +0000
Message-ID: <107766.patch.32c5f867c149@nixpkgs.nixlore.dev>
In-Reply-To: <107766@nixpkgs.nixlore.dev>
References: <107766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107766/commits/32c5f867c1493bbadc151da4287810069537a6f3
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows to change the derivation to use for the spacecookie server
binary. We probably should also use justStaticExecutables by default to
reduce the runtime closure of the service.
---
 nixos/modules/services/networking/spacecookie.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/spacecookie.nix b/nixos/modules/services/networking/spacecookie.nix
index 29c1c0f00120..4ddb137876d2 100644
--- a/nixos/modules/services/networking/spacecookie.nix
+++ b/nixos/modules/services/networking/spacecookie.nix
@@ -15,6 +15,18 @@ in {
 
       enable = mkEnableOption "spacecookie";
 
+      package = mkOption {
+        type = types.package;
+        default = pkgs.haskellPackages.spacecookie;
+        example = literalExample ''
+          pkgs.haskell.lib.justStaticExecutables pkgs.haskellPackages.spacecookie
+        '';
+        description = ''
+          The spacecookie derivation to use. This can be used to
+          override the used package or to use another version.
+        '';
+      };
+
       hostname = mkOption {
         type = types.str;
         default = "localhost";
@@ -62,7 +74,7 @@ in {
 
       serviceConfig = {
         Type = "notify";
-        ExecStart = "${pkgs.haskellPackages.spacecookie}/bin/spacecookie ${configFile}";
+        ExecStart = "${lib.getBin cfg.package}/bin/spacecookie ${configFile}";
         FileDescriptorStoreMax = 1;
 
         DynamicUser = true;
