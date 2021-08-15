From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nzbget: allow overriding nzbget package
Date: Sun, 15 Aug 2021 17:13:16 +0000
Message-ID: <134252.patch.0ffa838a2e98@nixpkgs.nixlore.dev>
In-Reply-To: <134252@nixpkgs.nixlore.dev>
References: <134252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134252/commits/0ffa838a2e98994267c8e259c8a238adee62eb6b
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nzbget.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nzbget.nix b/nixos/modules/services/misc/nzbget.nix
index 668179023a99..401efdad1be9 100644
--- a/nixos/modules/services/misc/nzbget.nix
+++ b/nixos/modules/services/misc/nzbget.nix
@@ -4,7 +4,7 @@ with lib;
 
 let
   cfg = config.services.nzbget;
-  pkg = pkgs.nzbget;
+  pkg = cfg.package;
   stateDir = "/var/lib/nzbget";
   configFile = if cfg.declarativeConfig == null then
                  "${stateDir}/nzbget.conf"
@@ -44,6 +44,13 @@ in
     services.nzbget = {
       enable = mkEnableOption "NZBGet";
 
+      package = mkOption {
+        type = types.package;
+        default = pkgs.nzbget;
+        defaultText = "pkgs.nzbget";
+        description = "NZBGet package to use";
+      };
+
       user = mkOption {
         type = types.str;
         default = "nzbget";
