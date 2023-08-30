From: "Avery Winters" <git@averywinters.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bind: use composable service config options
Date: Wed, 30 Aug 2023 15:21:42 +0000
Message-ID: <252368.patch.671f88b6d4ae@nixpkgs.nixlore.dev>
In-Reply-To: <252368@nixpkgs.nixlore.dev>
References: <252368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252368/commits/671f88b6d4ae1f29f7c2f981450619a8e851f8f3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes the bind service from using `serviceConfig.Exec*` options to
using the special `script`, `reload` and `preStop` options. This allows
people to add their own lines before or after the default scripts
without hitting definition conflicts.
---
 nixos/modules/services/networking/bind.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index f1829747bb1e0..d0387da0dd7c5 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -274,12 +274,9 @@ in
         ${pkgs.coreutils}/bin/mkdir -p ${cfg.directory}
         chown ${bindUser} ${cfg.directory}
       '';
-
-      serviceConfig = {
-        ExecStart = "${bindPkg.out}/sbin/named -u ${bindUser} ${optionalString cfg.ipv4Only "-4"} -c ${cfg.configFile} -f";
-        ExecReload = "${bindPkg.out}/sbin/rndc -k '/etc/bind/rndc.key' reload";
-        ExecStop = "${bindPkg.out}/sbin/rndc -k '/etc/bind/rndc.key' stop";
-      };
+      script = "${bindPkg.out}/sbin/named -u ${bindUser} ${optionalString cfg.ipv4Only "-4"} -c ${cfg.configFile} -f";
+      reload = "${bindPkg.out}/sbin/rndc -k '/etc/bind/rndc.key' reload";
+      preStop = "${bindPkg.out}/sbin/rndc -k '/etc/bind/rndc.key' stop";
 
       unitConfig.Documentation = "man:named(8)";
     };
