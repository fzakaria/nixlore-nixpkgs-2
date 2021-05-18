From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] fixup! symlinkJoin: Add support for multiple outputs
Date: Tue, 18 May 2021 15:46:27 +0000
Message-ID: <123535.patch.b6dc51c14810@nixpkgs.nixlore.dev>
In-Reply-To: <123535@nixpkgs.nixlore.dev>
References: <123535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123535/commits/b6dc51c1481014df97e32745e1a76b640a348549
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index 0ceec2e05730..2b1313bee5e0 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -345,6 +345,7 @@ rec {
         };
     in runCommand name args (
       ''
+        (
         set -o errexit -o pipefail -o nounset -o errtrace
         shopt -s inherit_errexit
 
@@ -369,6 +370,7 @@ rec {
             mv propagated-build-inputs $output_path/nix-support/propagated-build-inputs
           fi
         '') secondaryOutputs + ''
+        )
         ${postBuild}
       '');
 
