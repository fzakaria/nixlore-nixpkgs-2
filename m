From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ipfs: Add 0.7.0 in addition
Date: Fri, 16 Oct 2020 04:19:24 +0000
Message-ID: <100676.patch.aee9c60624d3@nixpkgs.nixlore.dev>
In-Reply-To: <100676@nixpkgs.nixlore.dev>
References: <100676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100676/commits/aee9c60624d3c1e2e70f3d8764d264a9da7e5b43
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IPFS has been evolving quite fast lately, so I think tracking new
release in stable NixOS is prudent.

(cherry picked from commit b75e4314544ae220a69d13fbd7676d85437fa15c)
---
 pkgs/applications/networking/ipfs/0.7.nix | 4 ++--
 pkgs/top-level/all-packages.nix           | 6 +++++-
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/ipfs/0.7.nix b/pkgs/applications/networking/ipfs/0.7.nix
index 5d1289edc333..01e808a9e725 100644
--- a/pkgs/applications/networking/ipfs/0.7.nix
+++ b/pkgs/applications/networking/ipfs/0.7.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "ipfs";
-  version = "0.6.0";
+  version = "0.7.0";
   rev = "v${version}";
 
   # go-ipfs makes changes to it's source tarball that don't match the git source.
   src = fetchurl {
     url = "https://github.com/ipfs/go-ipfs/releases/download/${rev}/go-ipfs-source.tar.gz";
-    sha256 = "14bgq2j2bjjy0pspy2lsj5dm3w9rmfha0l8kyq5ig86yhc4nzn80";
+    sha256 = "1fkzwm4qxxpmbjammk6s5qcyjxivfa0ydqz4mpz1w756c4jq0jf3";
   };
 
   # tarball contains multiple files/directories
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 173285897958..b0943060d9cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4557,9 +4557,13 @@ in
   iperf3 = callPackage ../tools/networking/iperf/3.nix { };
   iperf = iperf3;
 
-  ipfs = callPackage ../applications/networking/ipfs/0.6.nix {
+  ipfs = ipfs_0_6;
+  ipfs_latest = ipfs_0_7;
+  ipfs_0_6 = callPackage ../applications/networking/ipfs/0.6.nix {
     buildGoModule = buildGo114Module;
   };
+  ipfs_0_7 = callPackage ../applications/networking/ipfs/0.7.nix { };
+
   ipfs-migrator = callPackage ../applications/networking/ipfs-migrator { };
   ipfs-cluster = callPackage ../applications/networking/ipfs-cluster {
     buildGoModule = buildGo114Module;
