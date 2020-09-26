From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gammy: don't override installPhase anymore
Date: Sat, 26 Sep 2020 13:50:36 +0000
Message-ID: <98864.patch.d36d94949be9@nixpkgs.nixlore.dev>
In-Reply-To: <98864@nixpkgs.nixlore.dev>
References: <98864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98864/commits/d36d94949be93faeded03a861debd7aba655f6fc
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream issue has been fixed
---
 pkgs/tools/misc/gammy/default.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/tools/misc/gammy/default.nix b/pkgs/tools/misc/gammy/default.nix
index db897b200e51..a5da79950210 100644
--- a/pkgs/tools/misc/gammy/default.nix
+++ b/pkgs/tools/misc/gammy/default.nix
@@ -19,15 +19,6 @@ stdenv.mkDerivation {
 
   buildInputs = [ libXxf86vm ];
 
-  # FIXME remove when https://github.com/Fushko/gammy/issues/45 is fixed
-  installPhase = ''
-    runHook preInstall
-
-    install gammy -Dt $out/bin/
-
-    runHook postInstall
-  '';
-
   meta = with stdenv.lib; {
     description = "GUI tool for manual- of auto-adjusting of brightness/temperature";
     homepage = "https://github.com/Fushko/gammy";
