From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/epgstation: set NODE_ENV to "production"
Date: Sun, 14 Aug 2022 07:10:04 +0000
Message-ID: <186582.patch.00fe2c7e98b0@nixpkgs.nixlore.dev>
In-Reply-To: <186582@nixpkgs.nixlore.dev>
References: <186582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186582/commits/00fe2c7e98b0cb71846566d6375f5baaefbaf80e
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/video/epgstation/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/video/epgstation/default.nix b/nixos/modules/services/video/epgstation/default.nix
index ef502de8ea24..d3b05e4554eb 100644
--- a/nixos/modules/services/video/epgstation/default.nix
+++ b/nixos/modules/services/video/epgstation/default.nix
@@ -323,6 +323,8 @@ in
         ++ lib.optional config.services.mirakurun.enable "mirakurun.service"
         ++ lib.optional config.services.mysql.enable "mysql.service";
 
+      environment.NODE_ENV = "production";
+
       serviceConfig = {
         ExecStart = "${cfg.package}/bin/epgstation start";
         ExecStartPre = "+${preStartScript}";
