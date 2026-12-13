From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kabeljau: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:42:23 +0000
Message-ID: <601790.patch.ea92eca67365@nixpkgs.nixlore.dev>
In-Reply-To: <601790@nixpkgs.nixlore.dev>
References: <601790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601790/commits/ea92eca67365ae45ec9f799cf2756080d4c69d3e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kabeljau/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/kabeljau/package.nix b/pkgs/by-name/ka/kabeljau/package.nix
index ac951fddccfb..fee505e557ea 100644
--- a/pkgs/by-name/ka/kabeljau/package.nix
+++ b/pkgs/by-name/ka/kabeljau/package.nix
@@ -5,7 +5,7 @@
   just,
   imagemagick,
   makeWrapper,
-  bash,
+  bashNonInteractive,
   dialog,
 }:
 
@@ -20,12 +20,17 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-yZHDnzNTdDXHR+Pi3NODqw4npzuthHgOJYnTmIvGyUE=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   # Inkscape is needed in a just recipe where it is used to export the SVG icon to several different sized PNGs.
   nativeBuildInputs = [
     just
     imagemagick
     makeWrapper
   ];
+  # Shebang of kabeljau
+  buildInputs = [ bashNonInteractive ];
   postPatch = ''
     patchShebangs --host ${pname}
   '';
