From: "Evils" <evils.devils@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rasdaemon: remove syslog.target dependency
Date: Fri, 10 Dec 2021 07:28:25 +0000
Message-ID: <150003.patch.b22f50135c35@nixpkgs.nixlore.dev>
In-Reply-To: <150003@nixpkgs.nixlore.dev>
References: <150003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150003/commits/b22f50135c35784c8144b3637840b11cdb0e9ec2
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this was copied from upstream's unit file
but only used when the daemon runs in background mode
  --foreground is used unconditionally in this module
---
 nixos/modules/services/hardware/rasdaemon.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/hardware/rasdaemon.nix b/nixos/modules/services/hardware/rasdaemon.nix
index b1efe0f18c88..2d4c6d2ce959 100644
--- a/nixos/modules/services/hardware/rasdaemon.nix
+++ b/nixos/modules/services/hardware/rasdaemon.nix
@@ -137,7 +137,6 @@ in
         description = "the RAS logging daemon";
         documentation = [ "man:rasdaemon(1)" ];
         wantedBy = [ "multi-user.target" ];
-        after = [ "syslog.target" ];
 
         serviceConfig = {
           StateDirectory = optionalString (cfg.record) "rasdaemon";
