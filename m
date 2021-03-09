From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: remove quoting of response file
Date: Tue, 09 Mar 2021 05:11:25 +0000
Message-ID: <115479.patch.86e962a41a7a@nixpkgs.nixlore.dev>
In-Reply-To: <115479@nixpkgs.nixlore.dev>
References: <115479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115479/commits/86e962a41a7a4a40c7a74d3ea765d9363771fcb7
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build failures with clang:

    clang-7: error: unknown argument: '-fPIC                -target'
    clang-7: error: no such file or directory: '@<(printf %qn        -O2'
    clang-7: error: no such file or directory: 'x86_64-apple-darwin'

Introduced by 60c5cf9cea56ffd607b48fe07ff1174ea6a13afc in #112449
---
 pkgs/build-support/cc-wrapper/cc-wrapper.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index f033836a962f..d08fd24cd2d6 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -200,10 +200,10 @@ PATH="$path_backup"
 # Old bash workaround, see above.
 
 if (( "${NIX_CC_USE_RESPONSE_FILE:-@use_response_file_by_default@}" >= 1 )); then
-    exec @prog@ "@<(printf "%q\n" \
+    exec @prog@ @<(printf "%q\n" \
        ${extraBefore+"${extraBefore[@]}"} \
        ${params+"${params[@]}"} \
-       ${extraAfter+"${extraAfter[@]}"})"
+       ${extraAfter+"${extraAfter[@]}"})
 else
     exec @prog@ \
        ${extraBefore+"${extraBefore[@]}"} \
