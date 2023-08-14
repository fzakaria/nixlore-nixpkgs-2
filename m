From: "Artturi" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "gtk2,gtk3: rename derivation name"
Date: Mon, 14 Aug 2023 06:31:02 +0000
Message-ID: <249046.patch.a9428864ddd3@nixpkgs.nixlore.dev>
In-Reply-To: <249046@nixpkgs.nixlore.dev>
References: <249046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249046/commits/a9428864ddd355f2981596a5a9c773f29f345078
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It broke using `gtk3.name` in `--prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/"`
---
 pkgs/development/libraries/gtk/2.x.nix | 2 +-
 pkgs/development/libraries/gtk/3.x.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gtk/2.x.nix b/pkgs/development/libraries/gtk/2.x.nix
index 015d998b3d76..539cfc37051b 100644
--- a/pkgs/development/libraries/gtk/2.x.nix
+++ b/pkgs/development/libraries/gtk/2.x.nix
@@ -37,7 +37,7 @@ let
   };
 in
 stdenv.mkDerivation (finalAttrs: {
-  pname = "gtk2";
+  pname = "gtk+";
   version = "2.24.33";
 
   src = fetchurl {
diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index dc664a961c46..a527faf5a8be 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -62,7 +62,7 @@ let
 in
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "gtk3";
+  pname = "gtk+3";
   version = "3.24.38";
 
   outputs = [ "out" "dev" ] ++ lib.optional withIntrospection "devdoc";
