From: "name_snrl" <Demogorgon-74@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/trackpoint: make activateScript recursive
Date: Wed, 12 Apr 2023 21:03:38 +0000
Message-ID: <225942.patch.e9302c1105b1@nixpkgs.nixlore.dev>
In-Reply-To: <225942@nixpkgs.nixlore.dev>
References: <225942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225942/commits/e9302c1105b18756e3baa8fbd68b95db5e3949c8
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/trackpoint.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/trackpoint.nix b/nixos/modules/tasks/trackpoint.nix
index d197a0feb337..9881e4c25a9d 100644
--- a/nixos/modules/tasks/trackpoint.nix
+++ b/nixos/modules/tasks/trackpoint.nix
@@ -82,7 +82,7 @@ with lib;
 
       system.activationScripts.trackpoint =
         ''
-          ${config.systemd.package}/bin/udevadm trigger --attr-match=name="${cfg.device}"
+          ${config.systemd.package}/bin/udevadm trigger "$(${config.systemd.package}/bin/udevadm trigger -vn --attr-match=name="${cfg.device}")"
         '';
     })
 
