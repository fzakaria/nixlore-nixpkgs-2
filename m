From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Wed, 23 Feb 2022 05:06:53 +0000
Message-ID: <161464.patch.d1fa1ca77841@nixpkgs.nixlore.dev>
In-Reply-To: <161464@nixpkgs.nixlore.dev>
References: <161464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161464/commits/d1fa1ca77841f303add45c2a6c9f7550afe44816
X-GitHub-Login: alesya-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/vtm/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/vtm/default.nix b/pkgs/tools/misc/vtm/default.nix
index 3f59dfec4cb5..5066145b72af 100644
--- a/pkgs/tools/misc/vtm/default.nix
+++ b/pkgs/tools/misc/vtm/default.nix
@@ -1,4 +1,5 @@
-{ lib, stdenv
+{ lib
+, stdenv
 , fetchFromGitHub
 , cmake
 }:
@@ -15,16 +16,12 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ ];
-
   cmakeFlags = [ "../src" ];
 
   meta = {
     homepage = "https://vtm.netxs.online/";
     description = "Terminal multiplexer with window manager and session sharing";
-
     license = lib.licenses.mit;
-
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ ahuzik ];
   };
