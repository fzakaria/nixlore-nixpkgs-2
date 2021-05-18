From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] fixup! symlinkJoin: Add support for multiple outputs
Date: Tue, 18 May 2021 15:46:24 +0000
Message-ID: <123535.patch.056f316bd840@nixpkgs.nixlore.dev>
In-Reply-To: <123535@nixpkgs.nixlore.dev>
References: <123535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123535/commits/056f316bd8409c61ad8dc00b7b9da995d1ee5c55
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index 163c21050f64..d536edbc4562 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -347,9 +347,10 @@ rec {
         done
 
         for output in ${toString secondaryOutputs}; do
-          eval output_path=\$$output
+          output_path=''${!output}
           mkdir -p $output_path
-          for i in $(eval cat \$${output}PathsPath); do
+          output_paths_path_var=''${output}PathsPath
+          for i in $(cat ''${!output_paths_path_var}); do
             ${lndir}/bin/lndir -silent $i $output_path
 
             # Replace previously propagated build outputs with our
