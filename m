From: =?utf-8?q?Eduardo_S=C3=A1nchez_Mu=C3=B1oz?= <esm@eduardosm.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] librepcb: fix use of wrapQtApp
Date: Tue, 02 Mar 2021 21:13:59 +0000
Message-ID: <114891.patch.ca328cdcb03e@nixpkgs.nixlore.dev>
In-Reply-To: <114891@nixpkgs.nixlore.dev>
References: <114891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114891/commits/ca328cdcb03ed6b4d9dcf11940c8ea781b71da60
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Executables are automatically wrapped when wrapQtAppsHook is included, so using wrapQtApp will have them wrapped twice.
---
 pkgs/applications/science/electronics/librepcb/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/science/electronics/librepcb/default.nix b/pkgs/applications/science/electronics/librepcb/default.nix
index 394a17876155..76c4062b6d36 100644
--- a/pkgs/applications/science/electronics/librepcb/default.nix
+++ b/pkgs/applications/science/electronics/librepcb/default.nix
@@ -33,10 +33,6 @@ stdenv.mkDerivation rec {
       --replace 'GIT_COMMIT_SHA' 'GIT_COMMIT_SHA="\\\"${src.rev}\\\"" # '
   '';
 
-  preFixup = ''
-    wrapQtApp $out/bin/librepcb
-  '';
-
   meta = with lib; {
     description = "A free EDA software to develop printed circuit boards";
     homepage    = "https://librepcb.org/";
