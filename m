From: "Josh Bennett" <jbennett@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dockerTools: Add clarity to comment for multiLayered docker builds
Date: Tue, 21 Jun 2022 21:42:49 +0000
Message-ID: <178497.patch.647843302ae6@nixpkgs.nixlore.dev>
In-Reply-To: <178497@nixpkgs.nixlore.dev>
References: <178497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178497/commits/647843302ae61aabade14125efb54a89a603cb9b
X-GitHub-Login: joshuajbennett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 56057cb6435f..26292bf44fc3 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -943,8 +943,13 @@ rec {
 
           # Create $maxLayers worth of Docker Layers, one layer per store path
           # unless there are more paths than $maxLayers. In that case, create
-          # $maxLayers-1 for the most popular layers, and smush the remainaing
-          # store paths in to one final layer.
+          # $maxLayers-2 for the most popular store paths, and smush the
+          # remainaing store paths in to the second to last layer. The final
+          # layer is reserved for the least popular store path, which is the
+          # top level derivation. Placing this store path in an independent
+          # layer is a convenient way to ensure that the application binary
+          # can change from commit to commit with minimal impact on other
+          # layers, reducing the upload size when pushing new containers.
           #
           # The following code is fiddly w.r.t. ensuring every layer is
           # created, and that no paths are missed. If you change the
