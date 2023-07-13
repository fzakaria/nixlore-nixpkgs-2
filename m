From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] onionshare: drop disabled = !isPy3k after Python2 EOL
Date: Thu, 13 Jul 2023 22:46:10 +0000
Message-ID: <243353.patch.039c658f5f40@nixpkgs.nixlore.dev>
In-Reply-To: <243353@nixpkgs.nixlore.dev>
References: <243353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243353/commits/039c658f5f40eca8371690998ff1a8ec8e95a965
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/onionshare/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/networking/onionshare/default.nix b/pkgs/applications/networking/onionshare/default.nix
index 695dfba72f59..b9c88bf3bdc1 100644
--- a/pkgs/applications/networking/onionshare/default.nix
+++ b/pkgs/applications/networking/onionshare/default.nix
@@ -75,7 +75,6 @@ rec {
         inherit (tor) geoip;
       })
     ];
-    disabled = !isPy3k;
     propagatedBuildInputs = [
       colorama
       flask
@@ -127,7 +126,6 @@ rec {
       ./fix-qrcode-gui.patch
     ];
 
-    disabled = !isPy3k;
     propagatedBuildInputs = [
       onionshare
       pyqt5
