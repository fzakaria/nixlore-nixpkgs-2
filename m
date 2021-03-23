From: "Dylan Baker" <dylan@pnwbakers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt5: Include the "out" derivation as well as the "dev" in qt5.full
Date: Tue, 23 Mar 2021 20:38:58 +0000
Message-ID: <117403.patch.5cd983f6d316@nixpkgs.nixlore.dev>
In-Reply-To: <117403@nixpkgs.nixlore.dev>
References: <117403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117403/commits/5cd983f6d31643d5494aec9be04d352e056c50c3
X-GitHub-Login: dcbaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without a number of important Qt libraries (all of those with a "dev"
derivation) are not included in the bundled package, and qmake can't
find them.

Fixes #110199
---
 pkgs/development/libraries/qt-5/qt-env.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-5/qt-env.nix b/pkgs/development/libraries/qt-5/qt-env.nix
index da56c07779b9..b4a201c08cc4 100644
--- a/pkgs/development/libraries/qt-5/qt-env.nix
+++ b/pkgs/development/libraries/qt-5/qt-env.nix
@@ -5,7 +5,7 @@ buildEnv {
   paths = [ qtbase ] ++ paths;
 
   pathsToLink = [ "/bin" "/mkspecs" "/include" "/lib" "/share" ];
-  extraOutputsToInstall = [ "dev" ];
+  extraOutputsToInstall = [ "out" "dev" ];
 
   postBuild = ''
     rm "$out/bin/qmake"
