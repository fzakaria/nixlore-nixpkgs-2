From: "Gabriella Gonzalez" <Gabriel439@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_Use_`[[_=E2=80=A6_-ef_=E2=80=A6_]]`?=
Date: Wed, 14 Dec 2022 16:27:39 +0000
Message-ID: <206096.patch.c7f1bf41cdf1@nixpkgs.nixlore.dev>
In-Reply-To: <206096@nixpkgs.nixlore.dev>
References: <206096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206096/commits/c7f1bf41cdf1364996fb088184c7537f4bf9dc43
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… as suggested by @ncfavier

Co-authored-by: Naïm Favier <n@monade.li>
---
 nixos/modules/services/system/self-deploy.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/system/self-deploy.nix b/nixos/modules/services/system/self-deploy.nix
index ce546a326f34..3f4e128c848a 100644
--- a/nixos/modules/services/system/self-deploy.nix
+++ b/nixos/modules/services/system/self-deploy.nix
@@ -170,7 +170,7 @@ in
 
         ${lib.optionalString (cfg.switchCommand == "boot")
           ''
-          if [ "$(readlink /run/current-system)" != "$SYSTEM" ]; then
+          if [[ /run/current-system -ef "$SYSTEM" ]]; then
               systemctl reboot
           fi
           ''
