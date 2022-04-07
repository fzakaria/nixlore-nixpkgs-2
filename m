From: "Martin Messer" <martin.messer@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] checkpointedBuilds: allow dotglob and remove debugging leftover
Date: Thu, 07 Apr 2022 09:50:20 +0000
Message-ID: <167670.patch.c85d18ff9171@nixpkgs.nixlore.dev>
In-Reply-To: <167670@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670/commits/c85d18ff91710698f696cf964132967f9fc4bb5b
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-incremental.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/build-incremental.nix b/pkgs/build-support/build-incremental.nix
index 9c779befb20e..d3ddb3a68384 100644
--- a/pkgs/build-support/build-incremental.nix
+++ b/pkgs/build-support/build-incremental.nix
@@ -44,9 +44,8 @@ rec {
       set +e
       diff -ur ${previousBuildArtifacts}/sources ./ > sourceDifference.patch
       set -e
-      shopt -s extglob
+      shopt -s extglob dotglob
       rm -r !("sourceDifference.patch")
-      ls -al .
       ${pkgs.rsync}/bin/rsync -cutU --chown=$USER:$USER --chmod=+w -r ${previousBuildArtifacts}/outputs/* .
       patch -p 1 -i sourceDifference.patch
     '';
