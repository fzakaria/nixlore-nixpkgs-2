From: "lelgenio" <lelgenio@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amdgpu_top: fix GUI mode missing x11 and wayland libs
Date: Thu, 04 May 2023 03:16:57 +0000
Message-ID: <229793.patch.de9e53d994e6@nixpkgs.nixlore.dev>
In-Reply-To: <229793@nixpkgs.nixlore.dev>
References: <229793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229793/commits/de9e53d994e637d217927fa65c3bee319464f32c
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/amdgpu_top/default.nix | 34 ++++++++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/amdgpu_top/default.nix b/pkgs/tools/system/amdgpu_top/default.nix
index 75dd1bd4ac94..8355486ff540 100644
--- a/pkgs/tools/system/amdgpu_top/default.nix
+++ b/pkgs/tools/system/amdgpu_top/default.nix
@@ -1,4 +1,16 @@
-{ lib, rustPlatform, fetchFromGitHub, libdrm }:
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, libdrm
+, libX11
+, libGL
+, wayland
+, wayland-protocols
+, libxkbcommon
+, libXrandr
+, libXi
+, libXcursor
+}:
 
 rustPlatform.buildRustPackage rec {
   pname = "amdgpu_top";
@@ -13,7 +25,25 @@ rustPlatform.buildRustPackage rec {
 
   cargoLock.lockFile = ./Cargo.lock;
 
-  buildInputs = [ libdrm ];
+  buildInputs = [
+    libdrm
+    libX11
+    libGL
+    wayland
+    wayland-protocols
+    libxkbcommon
+    libXrandr
+    libXi
+    libXcursor
+  ];
+
+  postInstall = ''
+    install -D ./assets/${pname}.desktop -t $out/share/applications/
+  '';
+
+  postFixup = ''
+    patchelf --set-rpath "${lib.makeLibraryPath buildInputs}" $out/bin/${pname}
+  '';
 
   meta = with lib; {
     description = "Tool to display AMDGPU usage";
