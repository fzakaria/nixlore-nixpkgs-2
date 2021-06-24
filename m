From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] seatd: enable embedded seatd backend for libseat
Date: Thu, 24 Jun 2021 23:42:22 +0000
Message-ID: <128051.patch.d5bcba77a36f@nixpkgs.nixlore.dev>
In-Reply-To: <128051@nixpkgs.nixlore.dev>
References: <128051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128051/commits/d5bcba77a36f7266ee234fabddb6f828c681363c
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the new mechanism for wlroots-based compositors to be able to
run as root, with no logind or seatd running.
---
 pkgs/applications/misc/seatd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/seatd/default.nix b/pkgs/applications/misc/seatd/default.nix
index 62c613e14263..e07356d0c334 100644
--- a/pkgs/applications/misc/seatd/default.nix
+++ b/pkgs/applications/misc/seatd/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ systemd ];
 
-  mesonFlags = [ "-Dlogind=enabled" ];
+  mesonFlags = [ "-Dlogind=enabled" "-Dbuiltin=enabled" ];
 
   meta = with lib; {
     description = "A universal seat management library";
