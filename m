From: "Andrew Brooks" <andrewgrantbrooks@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] dockerTools: ensure runAsRoot script not optimized away in test
Date: Sat, 04 Feb 2023 00:00:43 +0000
Message-ID: <214438.patch.eb38ad04efae@nixpkgs.nixlore.dev>
In-Reply-To: <214438@nixpkgs.nixlore.dev>
References: <214438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214438/commits/eb38ad04efae0ebcd7217c4ccace3da0102d85af
X-GitHub-Login: agbrooks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 nixos/tests/docker-tools.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
index 58d1d45f2fad..09741858c82e 100644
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
