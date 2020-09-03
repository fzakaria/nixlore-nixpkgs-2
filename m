From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: Add missing patches to the Emacs derivations
Date: Thu, 03 Sep 2020 15:13:47 +0000
Message-ID: <97026.patch.556b29dd3efe@nixpkgs.nixlore.dev>
In-Reply-To: <97026@nixpkgs.nixlore.dev>
References: <97026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97026/commits/556b29dd3efe7a064d2eee8af635bcb23d21bda5
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

patches were removed by a recent refactoring of Emacs packages:

  967259e6b49 * emacs: Factor out expression to a generic build
---
 pkgs/applications/editors/emacs/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
index 69bb51e10f20..2067d6c77789 100644
--- a/pkgs/applications/editors/emacs/generic.nix
+++ b/pkgs/applications/editors/emacs/generic.nix
@@ -42,7 +42,7 @@ assert withXwidgets -> withGTK3 && webkitgtk != null;
 let
 
 in stdenv.mkDerivation {
-  inherit pname version;
+  inherit pname version patches;
 
   src = fetchurl {
     url = "mirror://gnu/emacs/${name}.tar.xz";
