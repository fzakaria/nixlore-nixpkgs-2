From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gitea-actions-runner: 0.1.8 -> 0.2.3
Date: Fri, 14 Jul 2023 20:41:05 +0000
Message-ID: <243539.patch.6611b19d3039@nixpkgs.nixlore.dev>
In-Reply-To: <243539@nixpkgs.nixlore.dev>
References: <243539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243539/commits/6611b19d30392e8d88456bf8e233ab807755006f
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitea.com/gitea/act_runner/compare/v0.1.8...v0.2.3

Changelog: https://gitea.com/gitea/act_runner/releases/tag/v0.2.3
---
 .../gitea-actions-runner/default.nix                      | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/gitea-actions-runner/default.nix b/pkgs/development/tools/continuous-integration/gitea-actions-runner/default.nix
index f445f00ea222..5e612876dba5 100644
--- a/pkgs/development/tools/continuous-integration/gitea-actions-runner/default.nix
+++ b/pkgs/development/tools/continuous-integration/gitea-actions-runner/default.nix
@@ -5,22 +5,22 @@
 
 buildGoModule rec {
   pname = "gitea-actions-runner";
-  version = "0.1.8";
+  version = "0.2.3";
 
   src = fetchFromGitea {
     domain = "gitea.com";
     owner = "gitea";
     repo = "act_runner";
     rev = "v${version}";
-    hash = "sha256-J67g0jy/5Dfmvu3bSPqH+r9+MuLyl2lZyEZrOovfNJI=";
+    hash = "sha256-RNH/12XV07nWhGnmR4FKJSSK/KnLA76+pKFHTPG8AAk=";
   };
 
-  vendorHash = "sha256-Ik4n1oB6MWE2djcM5CdDhJKx4IJsZu7eJr5St+T67B4=";
+  vendorHash = "sha256-VS1CIxV0e01h5L1UA4p8R1Z28yLOEZTMxS+gbEaJwKs=";
 
   ldflags = [
     "-s"
     "-w"
-    "-X gitea.com/gitea/act_runner/internal/pkg/ver.version=${version}"
+    "-X gitea.com/gitea/act_runner/internal/pkg/ver.version=v${version}"
   ];
 
   meta = with lib; {
