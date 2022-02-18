From: "Jan Seeger" <jan.seeger@thenybble.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mediatomb: make service use group
Date: Fri, 18 Feb 2022 12:20:52 +0000
Message-ID: <160611.patch.f1fe11906dfe@nixpkgs.nixlore.dev>
In-Reply-To: <160611@nixpkgs.nixlore.dev>
References: <160611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160611/commits/f1fe11906dfe0c83419eabf7980434ac83f2143a
X-GitHub-Login: jeeger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd service for mediatomb did not use the group configuration setting in the service configuration, I added in the group specification.
---
 nixos/modules/services/misc/mediatomb.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
index 360cdbac2a1e..ee5c0ef8d277 100644
--- a/nixos/modules/services/misc/mediatomb.nix
+++ b/nixos/modules/services/misc/mediatomb.nix
@@ -366,6 +366,7 @@ in {
       wantedBy = [ "multi-user.target" ];
       serviceConfig.ExecStart = "${binaryCommand} --port ${toString cfg.port} ${interfaceFlag} ${configFlag} --home ${cfg.dataDir}";
       serviceConfig.User = cfg.user;
+      serviceConfig.Group = cfg.group;
     };
 
     users.groups = optionalAttrs (cfg.group == "mediatomb") {
