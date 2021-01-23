From: "tobim" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Don't use rebuild-avoiding hacks
Date: Sat, 23 Jan 2021 11:55:19 +0000
Message-ID: <110581.patch.19bde4e8ab8b@nixpkgs.nixlore.dev>
In-Reply-To: <110581@nixpkgs.nixlore.dev>
References: <110581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110581/commits/19bde4e8ab8bb0f9f7dae71bce041d6b27fba938
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.optionals` makes the code more readable. A few rebuilds because of that are tolerable.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/re2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/re2/default.nix b/pkgs/development/libraries/re2/default.nix
index c298058d5a02..2d8d00597647 100644
--- a/pkgs/development/libraries/re2/default.nix
+++ b/pkgs/development/libraries/re2/default.nix
@@ -17,13 +17,13 @@ stdenv.mkDerivation {
     substituteInPlace Makefile  --replace "SED_INPLACE=sed -i '''" "SED_INPLACE=sed -i"
   '';
 
-  buildFlags = if stdenv.hostPlatform.isStatic then [ "static" ] else null;
+  buildFlags = lib.optionals stdenv.hostPlatform.isStatic [ "static" ];
 
   preCheck = "patchShebangs runtests";
   doCheck = true;
   checkTarget = "test";
 
-  installTargets = if stdenv.hostPlatform.isStatic then [ "static-install" ] else null;
+  installTargets = lib.optionals stdenv.hostPlatform.isStatic [ "static-install" ];
 
   doInstallCheck = true;
   installCheckTarget = "testinstall";
