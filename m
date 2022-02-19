From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grafana-image-renderer: fix build on 21.11
Date: Sat, 19 Feb 2022 10:52:58 +0000
Message-ID: <160873.patch.c92ca8c7ba72@nixpkgs.nixlore.dev>
In-Reply-To: <160873@nixpkgs.nixlore.dev>
References: <160873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160873/commits/c92ca8c7ba7255f81b88564d8c860c5699ac714b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't support `nativeBuildInputs` for `pkgConfig` here yet, so
working around it.
---
 pkgs/servers/monitoring/grafana-image-renderer/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana-image-renderer/default.nix b/pkgs/servers/monitoring/grafana-image-renderer/default.nix
index 35d44072a9f0..151667cf36e1 100644
--- a/pkgs/servers/monitoring/grafana-image-renderer/default.nix
+++ b/pkgs/servers/monitoring/grafana-image-renderer/default.nix
@@ -38,8 +38,7 @@ mkYarnPackage rec {
   yarnLock = ./yarn.lock;
 
   pkgConfig.sharp = {
-    nativeBuildInputs = [ nodePackages.node-gyp python3 pkg-config ];
-    buildInputs = [ glib vips ];
+    buildInputs = [ glib vips nodePackages.node-gyp python3 pkg-config ];
     postInstall = ''
       node-gyp rebuild
     '';
