From: "Daniel Hill" <daniel@gluo.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-vkcapture: fix xcursor not rendering
Date: Thu, 16 Feb 2023 02:55:58 +0000
Message-ID: <216576.patch.83aa89faa9e3@nixpkgs.nixlore.dev>
In-Reply-To: <216576@nixpkgs.nixlore.dev>
References: <216576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216576/commits/83aa89faa9e31442c26e106b7bcb1cb2d866441b
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

obs-vkcapture has an optional dependency on libxcb which is required for
rendering the cursor for x11 clients.

Signed-off-by: Daniel Hill <daniel@gluo.nz>
---
 pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix b/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix
index ba0e8a818263..c156ac288b66 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix
@@ -8,6 +8,7 @@
 , wayland-scanner
 , obs-studio
 , libX11
+, libxcb
 , vulkan-headers
 , vulkan-loader
 , libGL
@@ -35,6 +36,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libGL
     libX11
+    libxcb
     vulkan-headers
     vulkan-loader
     wayland
