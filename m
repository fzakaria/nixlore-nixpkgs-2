From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Revert "teams/maintainers list: show instructions for validating the contents"
Date: Mon, 20 Jun 2022 23:27:19 +0000
Message-ID: <178382.patch.0d54244c1703@nixpkgs.nixlore.dev>
In-Reply-To: <178382@nixpkgs.nixlore.dev>
References: <178382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178382/commits/0d54244c17030e4b506b57e9d10abdd68502dc23
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 9ed793229ca8a988f49b2001b13d33f0edc0790d.
---
 lib/tests/maintainers.nix       | 4 ++--
 maintainers/maintainer-list.nix | 6 +-----
 maintainers/team-list.nix       | 5 +----
 3 files changed, 4 insertions(+), 11 deletions(-)

diff --git a/lib/tests/maintainers.nix b/lib/tests/maintainers.nix
index 935d256d218d..d9d21ea74fbe 100644
--- a/lib/tests/maintainers.nix
+++ b/lib/tests/maintainers.nix
@@ -1,8 +1,8 @@
 # to run these tests (and the others)
 # nix-build nixpkgs/lib/tests/release.nix
 { # The pkgs used for dependencies for the testing itself
-  pkgs ? import ../.. {}
-, lib ? pkgs.lib
+  pkgs
+, lib
 }:
 
 let
diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 689503eb7a55..5e8a93473213 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -45,11 +45,7 @@
 
     More fields may be added in the future, however, in order to comply with GDPR this file should stay as minimal as possible.
 
-    When editing this file:
-     * keep the list alphabetically sorted
-     * test the validity of the format with:
-         nix-build lib/tests/maintainers.nix
-
+    Please keep the list alphabetically sorted.
     See `./scripts/check-maintainer-github-handles.sh` for an example on how to work with this data.
 */
 {
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 1b96dce645ef..2ea345a652d2 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -19,10 +19,7 @@
 
   More fields may be added in the future.
 
-  When editing this file:
-   * keep the list alphabetically sorted
-   * test the validity of the format with:
-       nix-build lib/tests/teams.nix
+  Please keep the list alphabetically sorted.
   */
 
 { lib }:
