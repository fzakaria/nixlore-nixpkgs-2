From: "vroad" <396351+vroad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] dockerTools.streamLayeredImage: simplify inherit statements
Date: Thu, 18 Mar 2021 14:26:49 +0000
Message-ID: <116749.patch.5199c7e6da7e@nixpkgs.nixlore.dev>
In-Reply-To: <116749@nixpkgs.nixlore.dev>
References: <116749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116749/commits/5199c7e6da7eb0d87744a04fdbda50e40e902e2e
X-GitHub-Login: vroad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/build-support/docker/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 8453ea4deedd..bf0b512fa1ea 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -767,8 +767,7 @@ rec {
       customisationLayer = symlinkJoin {
         name = "${baseName}-customisation-layer";
         paths = contentsList;
-        inherit extraCommands;
-        inherit fakeRootCommands;
+        inherit extraCommands fakeRootCommands;
         nativeBuildInputs = [ fakeroot ];
         postBuild = ''
           mv $out old_out
