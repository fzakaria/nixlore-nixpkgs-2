From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: add support for locating gdm's through /run/opengl-driver/lib
Date: Fri, 15 Oct 2021 13:36:14 +0000
Message-ID: <141768.patch.5dbd3048b386@nixpkgs.nixlore.dev>
In-Reply-To: <141768@nixpkgs.nixlore.dev>
References: <141768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141768/commits/5dbd3048b386cdffcc085ba153336a65be755f50
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should allow for non-mesa dri gdm backends to be discovered.
E.g. nvidia's new gdm backend
---
 pkgs/development/libraries/mesa/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 035ff3b6e9c3..6ab4320ff417 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -123,6 +123,11 @@ self = stdenv.mkDerivation {
     "-Dgallium-nine=${boolToString enableGalliumNine}" # Direct3D in Wine
     "-Dosmesa=${boolToString enableOSMesa}" # used by wine
     "-Dmicrosoft-clc=disabled" # Only relevant on Windows (OpenCL 1.2 API on top of D3D12)
+
+    # To enable non-mesa gdm backends to be found (e.g. Nvidia)
+    # The default path is ${placeholder "out"}/lib/gbm, however
+    # libgbm.so gets installed under $out/lib
+    "-Dgbm-backends-path=/run/opengl-driver/lib:${placeholder "out"}/lib/gbm:${placeholder "out"}/lib"
   ] ++ optionals stdenv.isLinux [
     "-Dglvnd=true"
   ] ++ optionals enableOpenCL [
