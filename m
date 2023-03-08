From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update nixos/modules/services/networking/syncplay.nix
Date: Wed, 08 Mar 2023 03:45:27 +0000
Message-ID: <220096.patch.fd671b1d1302@nixpkgs.nixlore.dev>
In-Reply-To: <220096@nixpkgs.nixlore.dev>
References: <220096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220096/commits/fd671b1d13022ff2deb58edbeb3d40050b920cac
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/syncplay.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/syncplay.nix b/nixos/modules/services/networking/syncplay.nix
index 73e1460fa678..0a66d93bf153 100644
--- a/nixos/modules/services/networking/syncplay.nix
+++ b/nixos/modules/services/networking/syncplay.nix
@@ -112,8 +112,8 @@ in
       serviceConfig = {
         User = cfg.user;
         Group = cfg.group;
-        LoadCredential = (lib.optional (cfg.passwordFile != null) "password:${cfg.passwordFile}")
-          ++ (lib.optional (cfg.saltFile != null) "salt:${cfg.saltFile}");
+        LoadCredential = lib.optional (cfg.passwordFile != null) "password:${cfg.passwordFile}"
+          ++ lib.optional (cfg.saltFile != null) "salt:${cfg.saltFile}";
       };
 
       script = ''
