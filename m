From: =?utf-8?q?L=C3=A1szl=C3=B3_Vask=C3=B3?= <1771332+vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nuspell: provide icu for dependent packages
Date: Tue, 28 Mar 2023 22:38:56 +0000
Message-ID: <223650.patch.7550a20a4562@nixpkgs.nixlore.dev>
In-Reply-To: <223650@nixpkgs.nixlore.dev>
References: <223650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223650/commits/7550a20a4562d6db134cee25a78173fe0e31168f
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Icu is required for dependent packages to properly link against
nuspell.

This change makes enchant to compile again
---
 pkgs/development/libraries/nuspell/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/nuspell/default.nix b/pkgs/development/libraries/nuspell/default.nix
index 1bd3cefbee32..9369b8cb5f29 100644
--- a/pkgs/development/libraries/nuspell/default.nix
+++ b/pkgs/development/libraries/nuspell/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ cmake pkg-config ];
-  buildInputs = [ icu ];
+  propagatedBuildInputs = [ icu ];
 
   outputs = [ "out" "lib" "dev" ];
 
