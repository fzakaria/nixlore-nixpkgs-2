From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/self-deploy: add gzip to path
Date: Tue, 13 Sep 2022 23:44:27 +0000
Message-ID: <191131.patch.026e83a4a8fa@nixpkgs.nixlore.dev>
In-Reply-To: <191131@nixpkgs.nixlore.dev>
References: <191131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191131/commits/026e83a4a8facf66f98715227537544c685dd40c
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service fails without it.
---
 nixos/modules/services/system/self-deploy.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/system/self-deploy.nix b/nixos/modules/services/system/self-deploy.nix
index db7b24f0829e..9b1ebfd37522 100644
--- a/nixos/modules/services/system/self-deploy.nix
+++ b/nixos/modules/services/system/self-deploy.nix
@@ -140,6 +140,7 @@ in
       path = with pkgs; [
         git
         gnutar
+        gzip
         nix
       ] ++ lib.optionals (cfg.switchCommand == "boot") [ systemd ];
 
