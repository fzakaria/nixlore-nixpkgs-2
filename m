From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] qt5.wrapQtAppsHook: move libs to depsTargetTargetPropagated
Date: Mon, 24 Apr 2023 00:24:40 +0000
Message-ID: <227901.patch.4e197fe79767@nixpkgs.nixlore.dev>
In-Reply-To: <227901@nixpkgs.nixlore.dev>
References: <227901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227901/commits/4e197fe797674df0b9a664f00836261ea586659f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/doc/builders/special/makesetuphook.section.md
---
 pkgs/development/libraries/qt-5/5.15/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index 5f8290090383..61468626c1d6 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -326,7 +326,8 @@ let
 
       wrapQtAppsHook = makeSetupHook {
         name = "wrap-qt5-apps-hook";
-        propagatedBuildInputs = [ self.qtbase.dev buildPackages.makeBinaryWrapper ]
+        propagatedBuildInputs = [ buildPackages.makeBinaryWrapper ];
+        depsTargetTargetPropagated = [ self.qtbase.dev ]
           ++ lib.optional stdenv.isLinux self.qtwayland.dev;
       } ../hooks/wrap-qt-apps-hook.sh;
     } // lib.optionalAttrs config.allowAliases {
