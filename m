From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixosTests.docker-tools: Fix syntax
Date: Sat, 19 Nov 2022 13:02:53 +0000
Message-ID: <201902.patch.cf7b358d69e2@nixpkgs.nixlore.dev>
In-Reply-To: <201902@nixpkgs.nixlore.dev>
References: <201902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201902/commits/cf7b358d69e2aaf330fd4219d2b552a250365645
X-GitHub-Login: ck3mp3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may be unnecessary, but I'm not waiting for the tests again.
---
 nixos/tests/docker-tools.nix | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
index bf0a511da2f6..98704ecb2fb6 100644
--- a/nixos/tests/docker-tools.nix
+++ b/nixos/tests/docker-tools.nix
@@ -420,18 +420,18 @@ import ./make-test-python.nix ({ pkgs, ... }: {
         )
 
     with subtest("Ensure correct architecture is present in manifests."):
-        docker.succeed(
-            "docker load --input='${examples.build-image-with-architecture}'",
-            "docker inspect build-image-with-architecture "
-              + "| ${pkgs.jq}/bin/jq -er '.[] | select(.Architecture=="arm64").Architecture'",
-            "docker rmi build-image-with-architecture",
-        )
-        docker.succeed(
-            "${examples.layered-image-with-architecture} | docker load",
-            "docker inspect layered-image-with-architecture "
-              + "| ${pkgs.jq}/bin/jq -er '.[] | select(.Architecture=="arm64").Architecture'",
-            "docker rmi layered-image-with-architecture",
-        )
+        docker.succeed("""
+            docker load --input='${examples.build-image-with-architecture}'
+            docker inspect build-image-with-architecture \
+              | ${pkgs.jq}/bin/jq -er '.[] | select(.Architecture=="arm64").Architecture'
+            docker rmi build-image-with-architecture
+        """)
+        docker.succeed("""
+            ${examples.layered-image-with-architecture} | docker load
+            docker inspect layered-image-with-architecture \
+              | ${pkgs.jq}/bin/jq -er '.[] | select(.Architecture=="arm64").Architecture'
+            docker rmi layered-image-with-architecture
+        """)
 
     with subtest("etc"):
         docker.succeed("${examples.etc} | docker load")
