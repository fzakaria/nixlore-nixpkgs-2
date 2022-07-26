From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_plymouth:_unstable-2021-10-18_=E2=86=92_22.02.122?=
Date: Tue, 26 Jul 2022 21:58:57 +0000
Message-ID: <183024.patch.0fa0c3e330ef@nixpkgs.nixlore.dev>
In-Reply-To: <183024@nixpkgs.nixlore.dev>
References: <183024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183024/commits/0fa0c3e330ef3bb3ff377d622c5605d44a5524c7
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.freedesktop.org/plymouth/plymouth/-/compare/18363cd887dbfe7e82a2f4cc1a49ef951391914...22.02.122

spinfinity now uses the configured logofile like the other themes:
https://gitlab.freedesktop.org/plymouth/plymouth/-/commit/729869f5c0cf1cfbc34c92456f70c649a6420daf
---
 nixos/modules/system/boot/plymouth.nix      |  5 -----
 pkgs/os-specific/linux/plymouth/default.nix | 12 +++---------
 2 files changed, 3 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
index 9b6472fea429..0d9b5f5b8e28 100644
--- a/nixos/modules/system/boot/plymouth.nix
+++ b/nixos/modules/system/boot/plymouth.nix
@@ -31,11 +31,6 @@ let
     # See: https://gitlab.freedesktop.org/plymouth/plymouth/-/issues/95#note_813768
     mkdir -p $out/share/plymouth/themes/spinner
     ln -s $logo $out/share/plymouth/themes/spinner/watermark.png
-
-    # Logo for spinfinity theme
-    # See: https://gitlab.freedesktop.org/plymouth/plymouth/-/issues/106
-    mkdir -p $out/share/plymouth/themes/spinfinity
-    ln -s $logo $out/share/plymouth/themes/spinfinity/header-image.png
   '';
 
   themesEnv = pkgs.buildEnv {
diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
index 4e755a28db8b..879f708e6355 100644
--- a/pkgs/os-specific/linux/plymouth/default.nix
+++ b/pkgs/os-specific/linux/plymouth/default.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation rec {
   pname = "plymouth";
-  version = "unstable-2021-10-18";
+  version = "22.02.122";
 
   outputs = [
     "out"
@@ -27,8 +27,8 @@ stdenv.mkDerivation rec {
     domain = "gitlab.freedesktop.org";
     owner = "plymouth";
     repo = "plymouth";
-    rev = "18363cd887dbfe7e82a2f4cc1a49ef9513919142";
-    sha256 = "sha256-+AP4ALOFdYFt/8MDXjMaHptkogCwK1iXKuza1zfMaws=";
+    rev = version;
+    sha256 = "sha256-0/2k1DtAnjnvF5LeHrbO6cHrFDyQ02AWUj1XgmOZ/wA=";
   };
 
   nativeBuildInputs = [
@@ -86,12 +86,6 @@ stdenv.mkDerivation rec {
     "sysconfdir=${placeholder "out"}/etc"
   ];
 
-  postInstall = ''
-    # Makes a symlink to /usr/share/pixmaps/system-logo-white.png
-    # We'll handle it in the nixos module.
-    rm $out/share/plymouth/themes/spinfinity/header-image.png
-  '';
-
   meta = with lib; {
     homepage = "https://www.freedesktop.org/wiki/Software/Plymouth/";
     description = "Boot splash and boot logger";
