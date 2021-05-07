From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arc-theme: 20210127 -> 20210412
Date: Fri, 07 May 2021 20:08:02 +0000
Message-ID: <122103.patch.bd5580a58b5d@nixpkgs.nixlore.dev>
In-Reply-To: <122103@nixpkgs.nixlore.dev>
References: <122103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122103/commits/bd5580a58b5d6c7aef00063bdddf7543e5bd941b
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF #122042
---
 pkgs/data/themes/arc/default.nix | 23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/data/themes/arc/default.nix b/pkgs/data/themes/arc/default.nix
index fff5e4bf41a5..9cb6200c52c4 100644
--- a/pkgs/data/themes/arc/default.nix
+++ b/pkgs/data/themes/arc/default.nix
@@ -1,7 +1,8 @@
 { lib, stdenv
 , fetchFromGitHub
 , sassc
-, autoreconfHook
+, meson
+, ninja
 , pkg-config
 , gtk3
 , gnome
@@ -13,22 +14,26 @@
 
 stdenv.mkDerivation rec {
   pname = "arc-theme";
-  version = "20210127";
+  version = "20210412";
 
   src = fetchFromGitHub {
     owner = "jnsh";
     repo = pname;
-    rev = version;
-    sha256 = "sha256-P7YZTD5bAWNWepL7qsZZAMf8ujzNbHOj/SLx8Fw3bi4=";
+    rev =  version;
+    sha256 = "BNJirtBtdWsIzQfsJsZzg1zFbJEzZPq1j2qZ+1QjRH8=";
+    fetchSubmodules = false;
   };
 
   nativeBuildInputs = [
-    autoreconfHook
+    meson
+    ninja
     pkg-config
     sassc
     optipng
     inkscape
     gtk3
+    cinnamon.cinnamon-common
+    gnome.gnome-shell
   ];
 
   propagatedUserEnvPkgs = [
@@ -43,14 +48,8 @@ stdenv.mkDerivation rec {
     export HOME="$NIX_BUILD_ROOT"
   '';
 
-  configureFlags = [
-    "--with-cinnamon=${cinnamon.cinnamon-common.version}"
-    "--with-gnome-shell=${gnome.gnome-shell.version}"
-    "--disable-unity"
-  ];
-
   postInstall = ''
-    install -Dm644 -t $out/share/doc/${pname} AUTHORS *.md
+    install -Dm644 -t $out/share/doc/${pname} $src/AUTHORS $src/*.md
   '';
 
   meta = with lib; {
