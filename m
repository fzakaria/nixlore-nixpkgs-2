From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kakoune: remove pkg-config, cleanup preConfigure
Date: Sun, 29 Aug 2021 20:43:45 +0000
Message-ID: <136125.patch.56feed592e34@nixpkgs.nixlore.dev>
In-Reply-To: <136125@nixpkgs.nixlore.dev>
References: <136125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136125/commits/56feed592e3441faa4eb7da016b04ee13148b447
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/kakoune/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/kakoune/default.nix b/pkgs/applications/editors/kakoune/default.nix
index dc91630b5cd2..2562a821b822 100644
--- a/pkgs/applications/editors/kakoune/default.nix
+++ b/pkgs/applications/editors/kakoune/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, pkg-config }:
+{ lib, stdenv, fetchFromGitHub }:
 
 with lib;
 
@@ -11,12 +11,10 @@ stdenv.mkDerivation rec {
     rev = "v${version}";
     sha256 = "13kc68vkrzg89khir6ayyxgbnmz16dhippcnw09hhzxivf5ayzpy";
   };
-  nativeBuildInputs = [ pkg-config ];
-  makeFlags = [ "debug=no" ];
+  makeFlags = [ "debug=no" "PREFIX=${placeholder "out"}" ];
 
   preConfigure = ''
     export version="v${version}"
-    export PREFIX=$out
   '';
 
   enableParallelBuilding = true;
