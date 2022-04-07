From: "Martin Messer" <martin.messer@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] checkpointBuilds: add hooks for checkpoint builds
Date: Thu, 07 Apr 2022 09:50:26 +0000
Message-ID: <167670.patch.a3e0a52de43d@nixpkgs.nixlore.dev>
In-Reply-To: <167670@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670/commits/a3e0a52de43d929493b6639e83cb701f197c2643
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/checkpoint-build.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/checkpoint-build.nix b/pkgs/build-support/checkpoint-build.nix
index be25ca4d04b1..e08dde353e89 100644
--- a/pkgs/build-support/checkpoint-build.nix
+++ b/pkgs/build-support/checkpoint-build.nix
@@ -36,8 +36,10 @@ rec {
     # Build tools, building in the source directory, instead of
     # having a build root directory, e.G the Linux kernel.
     installPhase = ''
+      runHook preCheckpointInstall
       mkdir -p $out/outputs
       cp -r ./* $out/outputs/
+      runHook postCheckpointInstall
     '';
   });
 
