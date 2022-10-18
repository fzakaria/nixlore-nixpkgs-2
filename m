From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wine: remove unrecognized flag --with-vkd3d
Date: Tue, 18 Oct 2022 22:11:03 +0000
Message-ID: <196659.patch.d86ccab26080@nixpkgs.nixlore.dev>
In-Reply-To: <196659@nixpkgs.nixlore.dev>
References: <196659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196659/commits/d86ccab260800bac5fbcfc8ff15a6515b241bd74
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`configure: WARNING: unrecognized options: --with-vkd3d`

Removed upstream in https://gitlab.winehq.org/wine/wine/-/commit/9d56ca72feb721034b79ca3a2fae4eceead88234
---
 pkgs/applications/emulators/wine/base.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
index a280b9d3e3d6..d30fe6039ec1 100644
--- a/pkgs/applications/emulators/wine/base.nix
+++ b/pkgs/applications/emulators/wine/base.nix
@@ -119,7 +119,6 @@ stdenv.mkDerivation ((lib.optionalAttrs (buildScript != null) {
   configureFlags = prevConfigFlags
     ++ lib.optionals supportFlags.waylandSupport [ "--with-wayland" ]
     ++ lib.optionals supportFlags.vulkanSupport [ "--with-vulkan" ]
-    ++ lib.optionals supportFlags.vkd3dSupport [ "--with-vkd3d" ]
     ++ lib.optionals (stdenv.isDarwin && !supportFlags.xineramaSupport) [ "--without-x" ];
 
   # Wine locates a lot of libraries dynamically through dlopen().  Add
