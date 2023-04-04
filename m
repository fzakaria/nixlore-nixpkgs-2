From: "Yueh-Shun Li" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] singularity-tools.buildImage: remove gawk from buildInputs
Date: Tue, 04 Apr 2023 11:15:15 +0000
Message-ID: <224636.patch.042d2c476410@nixpkgs.nixlore.dev>
In-Reply-To: <224636@nixpkgs.nixlore.dev>
References: <224636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224636/commits/042d2c4764103338f3ec372d0ce410ff19e785b8
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/singularity-tools/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
index b01124e47f01..647d415fb24c 100644
--- a/pkgs/build-support/singularity-tools/default.nix
+++ b/pkgs/build-support/singularity-tools/default.nix
@@ -5,7 +5,6 @@
 , writeMultipleReferencesToFile
 , writeScript
 , e2fsprogs
-, gawk
 , util-linux
 , bash
 , runtimeShell
@@ -39,7 +38,7 @@ rec {
       result = vmTools.runInLinuxVM (
         runCommand "${projectName}-image-${name}.sif"
           {
-            buildInputs = [ singularity e2fsprogs util-linux gawk ];
+            buildInputs = [ singularity e2fsprogs util-linux ];
             layerClosure = writeMultipleReferencesToFile (contents ++ [ bash runScriptFile ]);
             preVM = vmTools.createEmptyImage {
               size = diskSize;
