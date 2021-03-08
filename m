From: "Cyril Cohen" <cohen@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] More robust patchShebangs directives
Date: Mon, 08 Mar 2021 13:40:28 +0000
Message-ID: <115417.patch.8e255a6388da@nixpkgs.nixlore.dev>
In-Reply-To: <115417@nixpkgs.nixlore.dev>
References: <115417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115417/commits/8e255a6388da0cd57397d91e2dd3b9c53e2f5404
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/mathcomp/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/coq-modules/mathcomp/default.nix b/pkgs/development/coq-modules/mathcomp/default.nix
index ab8e2be4db65..4637edebdb77 100644
--- a/pkgs/development/coq-modules/mathcomp/default.nix
+++ b/pkgs/development/coq-modules/mathcomp/default.nix
@@ -63,8 +63,12 @@ let
         buildFlags = optional withDoc "doc";
 
         preBuild = ''
-          patchShebangs etc/utils/ssrcoqdep || true
-          patchShebangs etc/buildlibgraph || true
+          if [[ -f etc/utils/ssrcoqdep ]]
+          then patchShebangs etc/utils/ssrcoqdep
+          fi
+          if [[ -f etc/buildlibgraph ]]
+          then patchShebangs etc/buildlibgraph
+          fi
         '' + ''
           cd ${pkgpath}
         '' + optionalString (package == "all") pkgallMake;
