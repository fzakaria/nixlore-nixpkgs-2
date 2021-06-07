From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] webkitgtk: enable checkPhase
Date: Mon, 07 Jun 2021 17:38:05 +0000
Message-ID: <126101.patch.228b89ba3569@nixpkgs.nixlore.dev>
In-Reply-To: <126101@nixpkgs.nixlore.dev>
References: <126101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126101/commits/228b89ba3569395348ed25dfbc4d2fe30f665cc9
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/webkitgtk/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index 40f51d6f48a3..5dd8a8520279 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -222,6 +222,8 @@ stdenv.mkDerivation rec {
     sed 43i'#include <CommonCrypto/CommonCryptor.h>' -i Source/WTF/wtf/RandomDevice.cpp
   '';
 
+  doCheck = true;
+
   requiredSystemFeatures = [ "big-parallel" ];
 
   meta = with lib; {
