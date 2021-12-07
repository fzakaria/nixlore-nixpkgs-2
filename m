From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kconf: add ldflags
Date: Tue, 07 Dec 2021 07:52:12 +0000
Message-ID: <149278.patch.a2caf02fe4d2@nixpkgs.nixlore.dev>
In-Reply-To: <149278@nixpkgs.nixlore.dev>
References: <149278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149278/commits/a2caf02fe4d2a9cf2ae9dc33a1b5b0cd1241a64b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so the tool reports its version
---
 pkgs/applications/networking/cluster/kconf/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/cluster/kconf/default.nix b/pkgs/applications/networking/cluster/kconf/default.nix
index 76ebb7ec5b26..e549c8f09fb0 100644
--- a/pkgs/applications/networking/cluster/kconf/default.nix
+++ b/pkgs/applications/networking/cluster/kconf/default.nix
@@ -13,6 +13,10 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-Fq3V3vYaofB0TWt3t7uW1Dd7MlwMvh8RaRVpdq9XZh4=";
 
+  ldflags = [
+      "-s" "-w" "-X github.com/particledecay/kconf/build.Version=${version}"
+  ];
+
   meta = with lib; {
     description = "An opinionated command line tool for managing multiple kubeconfigs";
     homepage = "https://github.com/particledecay/kconf";
