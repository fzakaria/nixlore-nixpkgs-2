From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa-demos: Configure --with-system-data-files
Date: Wed, 09 Jun 2021 04:11:56 +0000
Message-ID: <126305.patch.b3f37af99468@nixpkgs.nixlore.dev>
In-Reply-To: <126305@nixpkgs.nixlore.dev>
References: <126305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126305/commits/b3f37af994686fded62c3e0da03c1e807a328f91
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #126301.

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/tools/graphics/mesa-demos/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/graphics/mesa-demos/default.nix b/pkgs/tools/graphics/mesa-demos/default.nix
index 14b7a038a130..550b06d0f0e2 100644
--- a/pkgs/tools/graphics/mesa-demos/default.nix
+++ b/pkgs/tools/graphics/mesa-demos/default.nix
@@ -12,6 +12,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ freeglut glew libX11 libXext libGL libGLU mesa mesa.osmesa wayland ];
   nativeBuildInputs = [ pkg-config ];
 
+  configureFlags = [ "--with-system-data-files" ];
   enableParallelBuilding = true;
 
   meta = with lib; {
