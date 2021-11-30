From: "Bruno Bzeznik" <Bruno.Bzeznik@univ-grenoble-alpes.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/science/biology/repseek/default.nix
Date: Tue, 30 Nov 2021 14:01:53 +0000
Message-ID: <148017.patch.4e4743cba672@nixpkgs.nixlore.dev>
In-Reply-To: <148017@nixpkgs.nixlore.dev>
References: <148017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148017/commits/4e4743cba672db8e0fee1826f2b206335d2a19b4
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/science/biology/repseek/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/biology/repseek/default.nix b/pkgs/applications/science/biology/repseek/default.nix
index 4588a8eb9742..5966c83b7a5f 100644
--- a/pkgs/applications/science/biology/repseek/default.nix
+++ b/pkgs/applications/science/biology/repseek/default.nix
@@ -10,8 +10,9 @@ stdenv.mkDerivation rec {
 
   preConfigure = ''
     mkdir -p $out/bin
-    substituteInPlace Makefile --replace "INSTALLDIR = \$\$HOME/bin" "INSTALLDIR = $out/bin/"
-    substituteInPlace Makefile --replace "CC= gcc" "CC = $CC"
+    substituteInPlace Makefile \
+      --replace "INSTALLDIR = \$\$HOME/bin" "INSTALLDIR = $out/bin/" \
+      --replace "CC= gcc" "CC = $CC"
   '' + lib.optionalString stdenv.isLinux ''
     substituteInPlace Makefile --replace "MACHINE = MACOSX" "MACHINE = LINUX"
   '';
