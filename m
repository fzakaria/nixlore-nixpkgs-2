From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] woodpecker-server: expose front-end with 'passthru'
Date: Tue, 21 Jun 2022 12:59:32 +0000
Message-ID: <178441.patch.3bc8ef9b9bec@nixpkgs.nixlore.dev>
In-Reply-To: <178441@nixpkgs.nixlore.dev>
References: <178441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178441/commits/3bc8ef9b9bec7642e6b14fd9e33b04180a3c41c0
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/woodpecker/server.nix      | 4 ++++
 pkgs/top-level/all-packages.nix                             | 6 +++---
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/woodpecker/server.nix b/pkgs/development/tools/continuous-integration/woodpecker/server.nix
index 7e9dd4ddfe0a..f6f7e1432dd4 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker/server.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker/server.nix
@@ -15,6 +15,10 @@ buildGoModule {
 
   CGO_ENABLED = 1;
 
+  passthru = {
+    inherit woodpecker-frontend;
+  };
+
   meta = common.meta // {
     description = "Woodpecker Continuous Integration server";
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 35dff18eddb9..6bc2245b0fe6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11495,9 +11495,9 @@ with pkgs;
 
   woodpecker-cli = callPackage ../development/tools/continuous-integration/woodpecker/cli.nix { };
 
-  woodpecker-server = callPackage ../development/tools/continuous-integration/woodpecker/server.nix { };
-
-  woodpecker-frontend = callPackage ../development/tools/continuous-integration/woodpecker/frontend.nix { };
+  woodpecker-server = callPackage ../development/tools/continuous-integration/woodpecker/server.nix {
+    woodpecker-frontend = callPackage ../development/tools/continuous-integration/woodpecker/frontend.nix { };
+  };
 
   woof = callPackage ../tools/misc/woof { };
 
