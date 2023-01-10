From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libgtop: use deterministic-uname
Date: Tue, 10 Jan 2023 20:57:22 +0000
Message-ID: <210102.patch.faee5b03a8f6@nixpkgs.nixlore.dev>
In-Reply-To: <210102@nixpkgs.nixlore.dev>
References: <210102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210102/commits/faee5b03a8f646c5ef401559e340401bb0271934
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this will make the build reproducible
libgtop_server2 contained
Linux 5.15.68 x86_64 This libgtop was compiled on %s %s %s
---
 pkgs/development/libraries/libgtop/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/libgtop/default.nix b/pkgs/development/libraries/libgtop/default.nix
index 517655080988..bfe0726c4543 100644
--- a/pkgs/development/libraries/libgtop/default.nix
+++ b/pkgs/development/libraries/libgtop/default.nix
@@ -7,6 +7,7 @@
 , gobject-introspection
 , gnome
 , gtk-doc
+, deterministic-uname
 }:
 
 stdenv.mkDerivation rec {
@@ -21,6 +22,8 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
+    # uname output embedded in https://gitlab.gnome.org/GNOME/libgtop/-/blob/master/src/daemon/Makefile.am
+    deterministic-uname
     pkg-config
     gtk-doc
     perl
