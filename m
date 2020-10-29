From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xcowsay: Patch shebangs in configure script
Date: Thu, 29 Oct 2020 14:21:45 +0000
Message-ID: <102052.patch.faa3acfa5096@nixpkgs.nixlore.dev>
In-Reply-To: <102052@nixpkgs.nixlore.dev>
References: <102052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102052/commits/faa3acfa50966c9af136921aec252ea1ef9c60bf
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/xcowsay/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/games/xcowsay/default.nix b/pkgs/games/xcowsay/default.nix
index dd95bf1e5a16..f4973a24d5c4 100644
--- a/pkgs/games/xcowsay/default.nix
+++ b/pkgs/games/xcowsay/default.nix
@@ -19,6 +19,11 @@ stdenv.mkDerivation rec {
     gdk-pixbuf # loading cow images
     librsvg # dreaming SVG images
   ];
+
+  preConfigure = "
+    patchShebangs ./configure
+  ";
+
   nativeBuildInputs = [ makeWrapper pkg-config ];
 
   configureFlags = [ "--enable-dbus" ];
