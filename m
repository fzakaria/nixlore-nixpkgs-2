From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libcdio: enable parallel building
Date: Wed, 25 Jan 2023 20:51:06 +0000
Message-ID: <212663.patch.336b58d845eb@nixpkgs.nixlore.dev>
In-Reply-To: <212663@nixpkgs.nixlore.dev>
References: <212663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212663/commits/336b58d845ebd3f18ece42f537bf0ca1f885b413
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested at -j4.
---
 pkgs/development/libraries/libcdio/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libcdio/default.nix b/pkgs/development/libraries/libcdio/default.nix
index 9394f26a9ec5..aacb7555a4b6 100644
--- a/pkgs/development/libraries/libcdio/default.nix
+++ b/pkgs/development/libraries/libcdio/default.nix
@@ -34,6 +34,8 @@ stdenv.mkDerivation rec {
   buildInputs = [ libcddb libiconv ncurses ]
     ++ lib.optionals stdenv.isDarwin [ Carbon IOKit ];
 
+  enableParallelBuilding = true;
+
   doCheck = !stdenv.isDarwin;
 
   meta = with lib; {
