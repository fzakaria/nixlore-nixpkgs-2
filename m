From: "lelgenio" <lelgenio@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] qt5: remove overrideScope'
Date: Tue, 22 Aug 2023 07:32:18 +0000
Message-ID: <250698.patch.86d427cd6190@nixpkgs.nixlore.dev>
In-Reply-To: <250698@nixpkgs.nixlore.dev>
References: <250698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250698/commits/86d427cd6190f14d5552e7d1a93e0c6394833cfc
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f6a944e359f382a47721bcf3d6f8ab3c5d306b82)
---
 pkgs/development/libraries/qt-5/5.15/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index 1b52f79c33cd7..e4b6e16d868ea 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -236,9 +236,6 @@ let
         propagatedBuildInputs = [ self.qtbase.dev buildPackages.makeBinaryWrapper ]
           ++ lib.optional stdenv.isLinux self.qtwayland.dev;
       } ../hooks/wrap-qt-apps-hook.sh;
-    } // lib.optionalAttrs config.allowAliases {
-      # remove before 23.11
-      overrideScope' = lib.warn "qt5 now uses makeScopeWithSplicing which does not have \"overrideScope'\", use \"overrideScope\"." self.overrideScope;
     };
 
 in makeScopeWithSplicing (generateSplicesForMkScope "qt5") (_: {}) (_: {}) addPackages
