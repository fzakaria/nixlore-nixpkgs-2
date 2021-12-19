From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnome.gnome-desktop: make deterministic
Date: Sun, 19 Dec 2021 19:07:39 +0000
Message-ID: <151356.patch.f58b14b0ac44@nixpkgs.nixlore.dev>
In-Reply-To: <151356@nixpkgs.nixlore.dev>
References: <151356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151356/commits/f58b14b0ac44e20e40791573329cfd3cc394024a
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

makes it so the date wont be added to gnome-version.xml
<date>2021-12-18</date>
---
 pkgs/desktops/gnome/core/gnome-desktop/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/desktops/gnome/core/gnome-desktop/default.nix b/pkgs/desktops/gnome/core/gnome-desktop/default.nix
index 766ed1b7cfb5..843f92a3b002 100644
--- a/pkgs/desktops/gnome/core/gnome-desktop/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-desktop/default.nix
@@ -75,6 +75,7 @@ stdenv.mkDerivation rec {
   mesonFlags = [
     "-Dgtk_doc=true"
     "-Ddesktop_docs=false"
+    "-Ddate_in_gnome_version=false"
   ];
 
   separateDebugInfo = stdenv.isLinux;
