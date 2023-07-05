From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] nixos/pixelfed: fix code cache cleanup
Date: Wed, 05 Jul 2023 23:05:31 +0000
Message-ID: <241788.patch.b6277a07d151@nixpkgs.nixlore.dev>
In-Reply-To: <241788@nixpkgs.nixlore.dev>
References: <241788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241788/commits/b6277a07d151f1ae483206dc2341d6effb67c814
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "bootstrap" directory only exists within the app's package.
The cached code is placed at the root of the runtime directory
instead.

(cherry picked from commit d99dd867fb4671d7527170d2c5311e6d8cf8eb88)
---
 nixos/modules/services/web-apps/pixelfed.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
index ada8465c4fee..f9dc9d066e1c 100644
--- a/nixos/modules/services/web-apps/pixelfed.nix
+++ b/nixos/modules/services/web-apps/pixelfed.nix
@@ -380,11 +380,11 @@ in {
       };
 
       script = ''
-        # Before running any PHP program, cleanup the bootstrap.
+        # Before running any PHP program, cleanup the code cache.
         # It's necessary if you upgrade the application otherwise you might
         # try to import non-existent modules.
-        rm -f ${cfg.runtimeDir}/bootstrap/app.php
-        rm -rf ${cfg.runtimeDir}/bootstrap/cache/*
+        rm -f ${cfg.runtimeDir}/app.php
+        rm -rf ${cfg.runtimeDir}/cache/*
 
         # Concatenate non-secret .env and secret .env
         rm -f ${cfg.dataDir}/.env
