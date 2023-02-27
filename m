From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] glmark2: fix cross
Date: Mon, 27 Feb 2023 10:40:18 +0000
Message-ID: <218591.patch.36a9e755b0c3@nixpkgs.nixlore.dev>
In-Reply-To: <218591@nixpkgs.nixlore.dev>
References: <218591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218591/commits/36a9e755b0c3d69a2668bf7d9c92093af7087fae
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/glmark2/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/glmark2/default.nix b/pkgs/tools/graphics/glmark2/default.nix
index 20447a77eed3..32ed2eb8c561 100644
--- a/pkgs/tools/graphics/glmark2/default.nix
+++ b/pkgs/tools/graphics/glmark2/default.nix
@@ -5,6 +5,7 @@
 , makeWrapper
 , meson
 , ninja
+, wayland-scanner
 , libjpeg
 , libpng
 , xorg
@@ -28,7 +29,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-WCvc5GqrAdpIKQ4LVqwO6ZGbzBgLCl49NxiGJynIjSQ=";
   };
 
-  nativeBuildInputs = [ pkg-config makeWrapper meson ninja ];
+  depsBuildBuild = [ pkg-config ];
+  nativeBuildInputs = [ pkg-config makeWrapper meson ninja wayland-scanner ];
   buildInputs = [
     libjpeg
     libpng
