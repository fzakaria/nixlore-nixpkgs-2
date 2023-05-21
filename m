From: "heinwol" <56993793+heinwol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipboard-jh: fixed broken system clipboard integration
Date: Sun, 21 May 2023 16:34:07 +0000
Message-ID: <233262.patch.afbbd3fcf67a@nixpkgs.nixlore.dev>
In-Reply-To: <233262@nixpkgs.nixlore.dev>
References: <233262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233262/commits/afbbd3fcf67a7c03a7586e1486ab21c013fd0ec5
X-GitHub-Login: heinwol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://github.com/NixOS/nixpkgs/issues/229659 as well as https://github.com/Slackadays/Clipboard/discussions/117
---
 pkgs/tools/misc/clipboard-jh/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/misc/clipboard-jh/default.nix b/pkgs/tools/misc/clipboard-jh/default.nix
index 1c064844dd36..c8cc8036e49a 100644
--- a/pkgs/tools/misc/clipboard-jh/default.nix
+++ b/pkgs/tools/misc/clipboard-jh/default.nix
@@ -4,6 +4,7 @@
 , cmake
 , libffi
 , pkg-config
+, patchelf
 , wayland-protocols
 , wayland
 , xorg
@@ -45,6 +46,10 @@ stdenv.mkDerivation rec {
     "-DINSTALL_PREFIX=${placeholder "out"}"
   ];
 
+  postFixup = lib.optionalString stdenv.isLinux ''
+    patchelf $out/bin/cb --add-rpath $out/lib
+  '';
+
   meta = with lib; {
     description = "Cut, copy, and paste anything, anywhere, all from the terminal";
     homepage = "https://github.com/Slackadays/clipboard";
