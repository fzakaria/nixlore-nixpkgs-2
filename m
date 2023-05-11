From: "datafoo" <34766150+datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] nixos/fail2ban: add bantime option
Date: Thu, 11 May 2023 13:21:01 +0000
Message-ID: <231290.patch.faf0f3077e9c@nixpkgs.nixlore.dev>
In-Reply-To: <231290@nixpkgs.nixlore.dev>
References: <231290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231290/commits/faf0f3077e9ce482d72f62c3c688367b496ae3d1
X-GitHub-Login: m9tdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 88009a3b19cbb8bf28a11adfbf3334ab763fcdde)
---
 nixos/modules/services/security/fail2ban.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
index e208eed008ae..72582befc509 100644
--- a/nixos/modules/services/security/fail2ban.nix
+++ b/nixos/modules/services/security/fail2ban.nix
@@ -79,6 +79,13 @@ in
         '';
       };
 
+      bantime = mkOption {
+        default = null;
+        type = types.nullOr types.str;
+        example = "10m";
+        description = lib.mdDoc "Number of seconds that a host is banned.";
+      };
+
       maxretry = mkOption {
         default = 3;
         type = types.ints.unsigned;
@@ -331,6 +338,9 @@ in
       ''}
       # Miscellaneous options
       ignoreip    = 127.0.0.1/8 ${optionalString config.networking.enableIPv6 "::1"} ${concatStringsSep " " cfg.ignoreIP}
+      ${optionalString (cfg.bantime != null) ''
+        bantime     = ${cfg.bantime}
+      ''}
       maxretry    = ${toString cfg.maxretry}
       backend     = systemd
       # Actions
