From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] podman: Add nixosTests.podman-dnsname to tests
Date: Wed, 02 Jun 2021 08:13:11 +0000
Message-ID: <125341.patch.eeefa0a65d69@nixpkgs.nixlore.dev>
In-Reply-To: <125341@nixpkgs.nixlore.dev>
References: <125341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125341/commits/eeefa0a65d69e9761a18e58f25b91f08e65686ad
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1d781e5c80d3c392933479a114e9e3857a1d9529)
---
 pkgs/applications/virtualization/podman/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/podman/default.nix b/pkgs/applications/virtualization/podman/default.nix
index 6c518ab8934a..10a6d726aef8 100644
--- a/pkgs/applications/virtualization/podman/default.nix
+++ b/pkgs/applications/virtualization/podman/default.nix
@@ -84,7 +84,10 @@ buildGoModule rec {
   passthru.tests = {
     inherit (nixosTests) podman;
     # related modules
-    inherit (nixosTests) podman-tls-ghostunnel;
+    inherit (nixosTests)
+      podman-tls-ghostunnel
+      podman-dnsname
+      ;
   };
 
   meta = with lib; {
