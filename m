From: "Philip Nelson" <me@pnelson.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextdns: add package override option
Date: Wed, 16 Dec 2020 07:06:23 +0000
Message-ID: <107005.patch.66b0655105dc@nixpkgs.nixlore.dev>
In-Reply-To: <107005@nixpkgs.nixlore.dev>
References: <107005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107005/commits/66b0655105dc2ab8e6d1bca41be8ba78a2ba3c6c
X-GitHub-Login: pnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow the service to run other package versions more easily.
---
 nixos/modules/services/networking/nextdns.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/nextdns.nix b/nixos/modules/services/networking/nextdns.nix
index b070eeec894f..3a45f594a919 100644
--- a/nixos/modules/services/networking/nextdns.nix
+++ b/nixos/modules/services/networking/nextdns.nix
@@ -12,6 +12,13 @@ in {
         default = false;
         description = "Whether to enable the NextDNS DNS/53 to DoH Proxy service.";
       };
+      package = mkOption {
+        default = pkgs.nextdns;
+        defaultText = "pkgs.nextdns";
+        example = "pkgs.unstable.nextdns";
+        type = types.package;
+        description = "NextDNS package to use.";
+      };
       arguments = mkOption {
         type = types.listOf types.str;
         default = [];
@@ -31,7 +38,7 @@ in {
       startLimitIntervalSec = 5;
       startLimitBurst = 10;
       serviceConfig = {
-        ExecStart = "${pkgs.nextdns}/bin/nextdns run ${escapeShellArgs config.services.nextdns.arguments}";
+        ExecStart = "${cfg.package}/bin/nextdns run ${escapeShellArgs config.services.nextdns.arguments}";
         RestartSec = 120;
         LimitMEMLOCK = "infinity";
       };
