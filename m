From: "Andrew Brooks" <andrewgrantbrooks@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] dockerTools: ensure runAsRoot script not optimized away in test
Date: Wed, 08 Mar 2023 17:56:03 +0000
Message-ID: <220179.patch.b257ed37d46a@nixpkgs.nixlore.dev>
In-Reply-To: <220179@nixpkgs.nixlore.dev>
References: <220179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220179/commits/b257ed37d46af3c1ba9b568838eaefc3bb656018
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
(cherry picked from commit eb38ad04efae0ebcd7217c4ccace3da0102d85af)
---
 nixos/tests/docker-tools.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
index 8d28ce2ef120..48c13588e165 100644
--- a/nixos/tests/docker-tools.nix
+++ b/nixos/tests/docker-tools.nix
@@ -41,7 +41,9 @@ let
       name = "repeated-layer-test";
       copyToRoot = pkgs.bash;
       # A runAsRoot script is required to force previous layers to be unpacked
-      runAsRoot = "";
+      runAsRoot = ''
+        echo 'runAsRoot has run.'
+      '';
     };
 in {
   name = "docker-tools";
