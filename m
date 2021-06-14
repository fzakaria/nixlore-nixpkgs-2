From: "Vincenzo Mantova" <xworld21@users.sf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] texlive: allow substitutes for texlive packages
Date: Mon, 14 Jun 2021 18:52:07 +0000
Message-ID: <126866.patch.8cb68856a698@nixpkgs.nixlore.dev>
In-Reply-To: <126866@nixpkgs.nixlore.dev>
References: <126866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126866/commits/8cb68856a698eed681f2e0065683e0f958fdac9c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0f1e7e09b56cc8d98c5d02b87dd2626be9456d9c)
---
 pkgs/tools/typesetting/tex/texlive/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index 4ba42cbce570..ef73ec214996 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -144,8 +144,7 @@ let
         // passthru
 
     else runCommand "texlive-${tlName}"
-      ( { # lots of derivations, not meant to be cached
-          preferLocalBuild = true; allowSubstitutes = false;
+      ( {
           inherit passthru;
         } // lib.optionalAttrs (fixedHash != null) {
           outputHash = fixedHash;
