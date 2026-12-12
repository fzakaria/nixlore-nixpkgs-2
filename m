From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] audio-mirroring: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:45:33 +0000
Message-ID: <601569.patch.8c3874711157@nixpkgs.nixlore.dev>
In-Reply-To: <601569@nixpkgs.nixlore.dev>
References: <601569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601569/commits/8c387471115705f35b73c4ac16c3a69c80e57833
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audio-mirroring/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/audio-mirroring/package.nix b/pkgs/by-name/au/audio-mirroring/package.nix
index 975a56206512..24db5ca73784 100644
--- a/pkgs/by-name/au/audio-mirroring/package.nix
+++ b/pkgs/by-name/au/audio-mirroring/package.nix
@@ -32,7 +32,11 @@ stdenv.mkDerivation rec {
     hash = "sha256-kiDGCl3De5dhDwwCf1F38gnGtfNpAVot0G0+Gxmyyp0=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
+    desktop-file-utils
     meson
     ninja
     pkg-config
@@ -44,7 +48,6 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    desktop-file-utils
     glib
     gtk4
     libadwaita
