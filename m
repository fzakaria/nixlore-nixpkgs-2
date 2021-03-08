From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] Update pkgs/build-support/cc-wrapper/cc-wrapper.sh
Date: Mon, 08 Mar 2021 18:22:13 +0000
Message-ID: <115435.patch.60c5cf9cea56@nixpkgs.nixlore.dev>
In-Reply-To: <115435@nixpkgs.nixlore.dev>
References: <115435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115435/commits/60c5cf9cea56ffd607b48fe07ff1174ea6a13afc
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Matthew Bauer <mjbauer95@gmail.com>
---
 pkgs/build-support/cc-wrapper/cc-wrapper.sh | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index d26b284ed3f8..b3e42c838a5e 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -182,13 +182,10 @@ PATH="$path_backup"
 # Old bash workaround, see above.
 
 if (( "${NIX_CC_USE_RESPONSE_FILE:-@use_response_file_by_default@}" >= 1 )); then
-    RESPONSE_FILE=$(mktemp)
-    printf "%q\n" \
+    exec @prog@ "@<(printf "%q\n" \
        ${extraBefore+"${extraBefore[@]}"} \
        ${params+"${params[@]}"} \
-       ${extraAfter+"${extraAfter[@]}"} \
-       > "${RESPONSE_FILE}"
-    exec @prog@ "@${RESPONSE_FILE}"
+       ${extraAfter+"${extraAfter[@]}"})"
 else
     exec @prog@ \
        ${extraBefore+"${extraBefore[@]}"} \
