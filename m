From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xfce.gigolo: upstream already moved from exo-csource to xdt-csource
Date: Wed, 28 Apr 2021 15:48:19 +0000
Message-ID: <121046.patch.37838e69eb29@nixpkgs.nixlore.dev>
In-Reply-To: <121046@nixpkgs.nixlore.dev>
References: <121046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121046/commits/37838e69eb2989128248b775b221bc2d29b465a4
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/applications/gigolo/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/gigolo/default.nix b/pkgs/desktops/xfce/applications/gigolo/default.nix
index 3a3a9bbc898f..4b7c258ca593 100644
--- a/pkgs/desktops/xfce/applications/gigolo/default.nix
+++ b/pkgs/desktops/xfce/applications/gigolo/default.nix
@@ -10,11 +10,6 @@ mkXfceDerivation {
 
   buildInputs = [ gtk3 glib ];
 
-  postPatch = ''
-    # exo-csource has been dropped from exo
-    substituteInPlace src/Makefile.am --replace exo-csource xdt-csource
-  '';
-
   meta = {
     description = "A frontend to easily manage connections to remote filesystems";
     license = with lib.licenses; [ gpl2Only ];
