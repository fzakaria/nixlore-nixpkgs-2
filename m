From: "Gabriella Gonzalez" <gabriel@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Remove spurious `set -x`
Date: Mon, 04 Apr 2022 21:35:13 +0000
Message-ID: <167240.patch.fa1fe934a6b5@nixpkgs.nixlore.dev>
In-Reply-To: <167240@nixpkgs.nixlore.dev>
References: <167240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167240/commits/fa1fe934a6b5dd1dc94c53d0f1492ef23f3fab24
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I accidentally committed this, but it was only for debugging purposes
---
 nixos/modules/services/system/self-deploy.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/system/self-deploy.nix b/nixos/modules/services/system/self-deploy.nix
index 2c59ea3ef8fd..87aea108b37c 100644
--- a/nixos/modules/services/system/self-deploy.nix
+++ b/nixos/modules/services/system/self-deploy.nix
@@ -143,7 +143,6 @@ in
       ] ++ lib.optionals (cfg.switchCommand == "boot") [ systemd ];
 
       script = ''
-        set -x
         if [ ! -e ${repositoryDirectory} ]; then
           mkdir --parents ${repositoryDirectory}
           git init ${repositoryDirectory}
