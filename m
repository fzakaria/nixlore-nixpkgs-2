From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pict-rs: add non-standard data & storage directories to RequiresMountsFor
Date: Sat, 15 Jul 2023 23:26:34 +0000
Message-ID: <243742.patch.4e8d9b908f84@nixpkgs.nixlore.dev>
In-Reply-To: <243742@nixpkgs.nixlore.dev>
References: <243742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243742/commits/4e8d9b908f84df200fd7db6b8b281e16b4291847
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/pict-rs.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/pict-rs.nix b/nixos/modules/services/web-apps/pict-rs.nix
index e1b8c8333553..23f6d841d110 100644
--- a/nixos/modules/services/web-apps/pict-rs.nix
+++ b/nixos/modules/services/web-apps/pict-rs.nix
@@ -1,7 +1,8 @@
-{ lib, pkgs, config, ... }:
+{ lib, pkgs, config, options, ... }:
 
 let
   cfg = config.services.pict-rs;
+  opt = options.services.pict-rs;
   inherit (lib) maintainers mkOption types;
 
   is03 = lib.versionOlder cfg.package.version "0.4.0";
@@ -100,6 +101,13 @@ in
         StateDirectory = "pict-rs";
         ExecStart = if is03 then "${lib.getBin cfg.package}/bin/pict-rs" else "${lib.getBin cfg.package}/bin/pict-rs run";
       };
+      unitConfig = {
+        RequiresMountsFor = [ ]
+          ++ lib.optional (cfg.dataDir != opt.dataDir.default) cfg.dataDir
+          ++ lib.optional (cfg.repoPath != null) cfg.repoPath
+          ++ lib.optional (cfg.storePath != null) cfg.storePath
+        ;
+      };
     };
   };
 
