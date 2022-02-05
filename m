From: "Colin L Rice" <colin@daedrum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipfs, ipfs-cluster, ipfs-migrator: Upgrade to use go 1.17
Date: Sat, 05 Feb 2022 06:46:25 +0000
Message-ID: <158212.patch.e0bc72368318@nixpkgs.nixlore.dev>
In-Reply-To: <158212@nixpkgs.nixlore.dev>
References: <158212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158212/commits/e0bc723683181c44a78b5982ca56dafc30b567b1
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This worked seamlessy - one hash update required.
---
 .../applications/networking/ipfs-cluster/default.nix |  2 +-
 pkgs/top-level/all-packages.nix                      | 12 +++---------
 2 files changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/ipfs-cluster/default.nix b/pkgs/applications/networking/ipfs-cluster/default.nix
index d66efa86a7f9..f565a2c5034f 100644
--- a/pkgs/applications/networking/ipfs-cluster/default.nix
+++ b/pkgs/applications/networking/ipfs-cluster/default.nix
@@ -4,7 +4,7 @@ buildGoModule rec {
   pname = "ipfs-cluster";
   version = "0.14.4";
 
-  vendorSha256 = "sha256-4j6aPs17YNXyPIRr5NshAPYIfNM08GlYV13jnGtJzQc=";
+  vendorSha256 = "sha256-w27C973cMfeec1ewOf5L1b+bhZ1gsByDaQnYCz+zXx0=";
 
   src = fetchFromGitHub {
     owner = "ipfs";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 05307f1e9461..1597d1755e61 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6730,15 +6730,9 @@ with pkgs;
   iperf3 = callPackage ../tools/networking/iperf/3.nix { };
   iperf = iperf3;
 
-  ipfs = callPackage ../applications/networking/ipfs {
-    buildGoModule = buildGo116Module;
-  };
-  ipfs-migrator = callPackage ../applications/networking/ipfs-migrator {
-    buildGoModule = buildGo116Module;
-  };
-  ipfs-cluster = callPackage ../applications/networking/ipfs-cluster {
-    buildGoModule = buildGo116Module;
-  };
+  ipfs = callPackage ../applications/networking/ipfs { };
+  ipfs-migrator = callPackage ../applications/networking/ipfs-migrator { };
+  ipfs-cluster = callPackage ../applications/networking/ipfs-cluster { };
 
   ipget = callPackage ../applications/networking/ipget { };
 
