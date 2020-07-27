From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] Revert "transmission: Remove $out/share/doc"
Date: Mon, 27 Jul 2020 01:45:30 +0000
Message-ID: <93943.patch.2596c96f8738@nixpkgs.nixlore.dev>
In-Reply-To: <93943@nixpkgs.nixlore.dev>
References: <93943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93943/commits/2596c96f8738998129743b4d1a63b3ce94d368d5
X-GitHub-Login: piq9117
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 25bc56fcb8f1afc64d7f15fbc68e8ad3b8a1567a.
---
 pkgs/applications/networking/p2p/transmission/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/networking/p2p/transmission/default.nix b/pkgs/applications/networking/p2p/transmission/default.nix
index 9d37f1f43981..ab4fc0908ba8 100644
--- a/pkgs/applications/networking/p2p/transmission/default.nix
+++ b/pkgs/applications/networking/p2p/transmission/default.nix
@@ -57,9 +57,6 @@ in stdenv.mkDerivation {
   ++ lib.optionals enableQt [ qt5.wrapQtAppsHook ]
   ;
 
-  # Doc has high risk of collisions
-  postInstall = "rm -r $out/share/doc";
-
   buildInputs = [
     openssl
     curl
