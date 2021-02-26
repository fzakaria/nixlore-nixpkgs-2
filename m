From: =?utf-8?q?Jakub_K=C4=85dzio=C5=82ka?= <kuba@kadziolka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tox-node: fix build
Date: Fri, 26 Feb 2021 18:09:56 +0000
Message-ID: <114493.patch.3bd0b03fb3fe@nixpkgs.nixlore.dev>
In-Reply-To: <114493@nixpkgs.nixlore.dev>
References: <114493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114493/commits/3bd0b03fb3fe9c1a274f69fba39d902490ea81ea
X-GitHub-Login: meithecatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The custom installPhase got broken as the rust build scripts only
provide $releaseDir in postInstall hooks. The default rust installPhase
installs the same files, so the custom one is unnecessary.
---
 pkgs/tools/networking/tox-node/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/tools/networking/tox-node/default.nix b/pkgs/tools/networking/tox-node/default.nix
index f250b8d6b65e..0b682fa97c14 100644
--- a/pkgs/tools/networking/tox-node/default.nix
+++ b/pkgs/tools/networking/tox-node/default.nix
@@ -21,14 +21,6 @@ buildRustPackage rec {
 
   SODIUM_USE_PKG_CONFIG = "yes";
 
-  installPhase = ''
-    runHook preInstall
-
-    install -D $releaseDir/tox-node $out/bin/tox-node
-
-    runHook postInstall
-  '';
-
   doCheck = false;
 
   cargoSha256 = "sha256-kCT2ulB+c2OlsABkyXyzrHfD/G92EPCdTO34FR5oSws=";
