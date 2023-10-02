From: "Benjamin Lee" <benjamin@computer.surgery>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/soju: add package option
Date: Mon, 02 Oct 2023 05:16:49 +0000
Message-ID: <258520.patch.4959d7bcd8f4@nixpkgs.nixlore.dev>
In-Reply-To: <258520@nixpkgs.nixlore.dev>
References: <258520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258520/commits/4959d7bcd8f41d05a29fed8cb86a0456a1cf557f
X-GitHub-Login: olivia-fl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/soju.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/soju.nix b/nixos/modules/services/networking/soju.nix
index d69ec08ca13a..34798d15194d 100644
--- a/nixos/modules/services/networking/soju.nix
+++ b/nixos/modules/services/networking/soju.nix
@@ -29,6 +29,8 @@ in
   options.services.soju = {
     enable = mkEnableOption (lib.mdDoc "soju");
 
+    package = mkPackageOption pkgs "soju" { };
+
     listen = mkOption {
       type = types.listOf types.str;
       default = [ ":6697" ];
@@ -115,7 +117,7 @@ in
       serviceConfig = {
         DynamicUser = true;
         Restart = "always";
-        ExecStart = "${pkgs.soju}/bin/soju -config ${configFile}";
+        ExecStart = "${cfg.package}/bin/soju -config ${configFile}";
         StateDirectory = "soju";
       };
     };
