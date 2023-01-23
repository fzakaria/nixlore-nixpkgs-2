From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Remove installCheckPhase
Date: Mon, 23 Jan 2023 10:35:02 +0000
Message-ID: <212242.patch.e6276c1d1991@nixpkgs.nixlore.dev>
In-Reply-To: <212242@nixpkgs.nixlore.dev>
References: <212242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212242/commits/e6276c1d199100136f1cbdc91cfa02ac9351591d
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no --version flag on the openmvs binaries.
---
 pkgs/applications/science/misc/openmvs/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/applications/science/misc/openmvs/default.nix b/pkgs/applications/science/misc/openmvs/default.nix
index 2ea25215e0e9..fde756181cca 100644
--- a/pkgs/applications/science/misc/openmvs/default.nix
+++ b/pkgs/applications/science/misc/openmvs/default.nix
@@ -72,13 +72,6 @@ stdenv.mkDerivation rec {
     runHook postCheck
   '';
 
-  doInstallCheck = true;
-  installCheckPhase = ''
-    runHook preInstallCheck
-    $out/bin/TextureMesh -v
-    runHook postInstallCheck
-  '';
-
   meta = {
     description = "Open Multi-View Stereo reconstruction library";
     homepage = "https://github.com/cdcseacave/openMVS";
