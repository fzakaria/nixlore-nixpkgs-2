From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] yaft: Provide terminfo in separate output
Date: Mon, 04 Sep 2023 23:10:39 +0000
Message-ID: <253334.patch.c5de4a5be3d5@nixpkgs.nixlore.dev>
In-Reply-To: <253334@nixpkgs.nixlore.dev>
References: <253334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253334/commits/c5de4a5be3d54436d8cdf2deb3f40dd7c52ddea6
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/terminfo.nix                     | 1 +
 pkgs/applications/terminal-emulators/yaft/default.nix | 8 ++++++++
 2 files changed, 9 insertions(+)

diff --git a/nixos/modules/config/terminfo.nix b/nixos/modules/config/terminfo.nix
index f9a2ae6eec421..1ae8e82c471e6 100644
--- a/nixos/modules/config/terminfo.nix
+++ b/nixos/modules/config/terminfo.nix
@@ -33,6 +33,7 @@ with lib;
       termite
       tmux
       wezterm
+      yaft
     ]));
 
     environment.pathsToLink = [
diff --git a/pkgs/applications/terminal-emulators/yaft/default.nix b/pkgs/applications/terminal-emulators/yaft/default.nix
index 5471ee45e0a3c..c38d90bd4043b 100644
--- a/pkgs/applications/terminal-emulators/yaft/default.nix
+++ b/pkgs/applications/terminal-emulators/yaft/default.nix
@@ -4,6 +4,8 @@ stdenv.mkDerivation rec {
   version = "0.2.9";
   pname = "yaft";
 
+  outputs = [ "out" "terminfo" ];
+
   src = fetchFromGitHub {
     owner = "uobikiemukot";
     repo = "yaft";
@@ -15,6 +17,12 @@ stdenv.mkDerivation rec {
 
   installFlags = [ "PREFIX=$(out)" "MANPREFIX=$(out)/share/man" ];
 
+  postInstall = ''
+    mkdir -p $out/nix-support $terminfo/share
+    mv $out/share/terminfo $terminfo/share/
+    echo "$terminfo" >> $out/nix-support/propagated-user-env-packages
+  '';
+
   meta = {
     homepage = "https://github.com/uobikiemukot/yaft";
     description = "Yet another framebuffer terminal";
