From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] nixos/gitlab: Add findutils to runtime dependencies
Date: Tue, 04 Oct 2022 16:00:49 +0000
Message-ID: <194440.patch.93c66f9462be@nixpkgs.nixlore.dev>
In-Reply-To: <194440@nixpkgs.nixlore.dev>
References: <194440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194440/commits/93c66f9462be9e22523f027e1f0ef90ff0c2bb3f
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for the gitlab:cleanup:orphan_job_artifact_files rake task.
---
 nixos/modules/services/misc/gitlab.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index 34c20cb83b77..98d822c19de7 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -198,6 +198,7 @@ let
     postgresqlPackage
     coreutils
     procps
+    findutils # Needed for gitlab:cleanup:orphan_job_artifact_files
   ];
 
   gitlab-rake = pkgs.stdenv.mkDerivation {
