From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia-vaapi-driver: mark as high priority for collisions
Date: Mon, 21 Mar 2022 06:40:44 +0000
Message-ID: <165064.patch.3c105b417dfa@nixpkgs.nixlore.dev>
In-Reply-To: <165064@nixpkgs.nixlore.dev>
References: <165064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165064/commits/3c105b417dfa85e4baf6f7b821aa7f3e4c574d44
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more well maintained that the existing
`vaapiVdpau` package.

vaapiVdpau: https://cgit.freedesktop.org/vaapi/vdpau-driver
nvidia-vaapi-driver: https://github.com/elFarto/nvidia-vaapi-driver
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26ffdb577550..d30c8b361227 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19429,7 +19429,7 @@ with pkgs;
 
   nvidia-texture-tools = callPackage ../development/libraries/nvidia-texture-tools { };
 
-  nvidia-vaapi-driver = callPackage ../development/libraries/nvidia-vaapi-driver { };
+  nvidia-vaapi-driver = lib.hiPrio (callPackage ../development/libraries/nvidia-vaapi-driver { });
 
   nvidia-video-sdk = callPackage ../development/libraries/nvidia-video-sdk { };
 
