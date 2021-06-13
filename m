From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hqplayerd: fix web output dir
Date: Sun, 13 Jun 2021 22:59:51 +0000
Message-ID: <126798.patch.bb15a691f24b@nixpkgs.nixlore.dev>
In-Reply-To: <126798@nixpkgs.nixlore.dev>
References: <126798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126798/commits/bb15a691f24ba6a3e8378b1bbe5e3dc72f93fa5a
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/hqplayerd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/hqplayerd/default.nix b/pkgs/servers/hqplayerd/default.nix
index 594085d422ef..80363e8e76bb 100644
--- a/pkgs/servers/hqplayerd/default.nix
+++ b/pkgs/servers/hqplayerd/default.nix
@@ -70,8 +70,8 @@ stdenv.mkDerivation rec {
     cp ./usr/share/doc/hqplayerd/* $out/share/doc/hqplayerd
 
     # misc service support files
-    mkdir -p $out/var/lib/hqplayerd
-    cp -r ./var/lib/hqplayer/web $out/var/lib/hqplayer
+    mkdir -p $out/var/lib/hqplayer
+    cp -r ./var/lib/hqplayer/web $out/var/lib/hqplayer/web
 
     runHook postInstall
   '';
