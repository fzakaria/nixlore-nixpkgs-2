From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/path/tests: Add --show-trace
Date: Mon, 26 Jun 2023 11:43:58 +0000
Message-ID: <239913.patch.75bae15d6b49@nixpkgs.nixlore.dev>
In-Reply-To: <239913@nixpkgs.nixlore.dev>
References: <239913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239913/commits/75bae15d6b49f789d2f01d047c8451382c206645
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should help troubleshoot errors.
Fyi --eval is just a flag, not an option with a value.

(cherry picked from commit 050e7e29aac1606a64b7a189b0affbc6a8e497df)
---
 lib/path/tests/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/path/tests/default.nix b/lib/path/tests/default.nix
index 9a31e42828f4..6b8e515f4330 100644
--- a/lib/path/tests/default.nix
+++ b/lib/path/tests/default.nix
@@ -24,8 +24,9 @@ pkgs.runCommand "lib-path-tests" {
   export TEST_LIB=$PWD/lib
 
   echo "Running unit tests lib/path/tests/unit.nix"
-  nix-instantiate --eval lib/path/tests/unit.nix \
-    --argstr libpath "$TEST_LIB"
+  nix-instantiate --eval --show-trace \
+    --argstr libpath "$TEST_LIB" \
+    lib/path/tests/unit.nix
 
   echo "Running property tests lib/path/tests/prop.sh"
   bash lib/path/tests/prop.sh ${toString seed}
