From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio: add opengl runpath to LD_LIBRARY_PATH
Date: Tue, 07 Mar 2023 11:53:27 +0000
Message-ID: <219973.patch.cce075ab5f07@nixpkgs.nixlore.dev>
In-Reply-To: <219973@nixpkgs.nixlore.dev>
References: <219973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219973/commits/cce075ab5f07bd6126ddcd726f40a200ff66eaca
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this patch obs fails to find libnvidia-encode and cannot use
nvenc for hardware encoding.
---
 pkgs/applications/video/obs-studio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index 2ac85084b413..bf4ef0eb6e44 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -133,7 +133,7 @@ stdenv.mkDerivation rec {
   dontWrapGApps = true;
   preFixup = ''
     qtWrapperArgs+=(
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ xorg.libX11 libvlc ]}"
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ xorg.libX11 libvlc addOpenGLRunpath.driverLink ]}"
       ''${gappsWrapperArgs[@]}
     )
   '';
