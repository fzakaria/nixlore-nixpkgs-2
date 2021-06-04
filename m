From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bind: add extraPreStart option
Date: Fri, 04 Jun 2021 18:02:12 +0000
Message-ID: <125715.patch.362a56df0c0d@nixpkgs.nixlore.dev>
In-Reply-To: <125715@nixpkgs.nixlore.dev>
References: <125715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125715/commits/362a56df0c0db0eb98d0918932bb3898ca96fcd5
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/bind.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index 20eef2c3455b..015e2bf51310 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -190,6 +190,14 @@ in
         '';
       };
 
+      extraPreStart = mkOption {
+        type = types.lines;
+        default = "";
+        description = "
+          Extra lines to be executed as part of the service preStart.
+        ";
+      };
+
       configFile = mkOption {
         type = types.path;
         default = confFile;
@@ -230,6 +238,8 @@ in
 
         ${pkgs.coreutils}/bin/mkdir -p /run/named
         chown ${bindUser} /run/named
+
+        ${cfg.extraPreStart}
       '';
 
       serviceConfig = {
