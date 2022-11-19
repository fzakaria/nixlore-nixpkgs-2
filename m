From: "Christian Kemper" <christian.kemper@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fix docker inspect image reference
Date: Sat, 19 Nov 2022 13:02:51 +0000
Message-ID: <201902.patch.afe2d0bb8b10@nixpkgs.nixlore.dev>
In-Reply-To: <201902@nixpkgs.nixlore.dev>
References: <201902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201902/commits/afe2d0bb8b10de5f335952581a29c6d1f8929d21
X-GitHub-Login: ck3mp3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/docker-tools.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
index 71ef9ecc5d7b..bf0a511da2f6 100644
--- a/nixos/tests/docker-tools.nix
+++ b/nixos/tests/docker-tools.nix
@@ -422,13 +422,13 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     with subtest("Ensure correct architecture is present in manifests."):
         docker.succeed(
             "docker load --input='${examples.build-image-with-architecture}'",
-            "docker inspect ${examples.build-image-with-architecture} "
+            "docker inspect build-image-with-architecture "
               + "| ${pkgs.jq}/bin/jq -er '.[] | select(.Architecture=="arm64").Architecture'",
             "docker rmi build-image-with-architecture",
         )
         docker.succeed(
             "${examples.layered-image-with-architecture} | docker load",
-            "docker inspect ${examples.layered-image-with-architecture} "
+            "docker inspect layered-image-with-architecture "
               + "| ${pkgs.jq}/bin/jq -er '.[] | select(.Architecture=="arm64").Architecture'",
             "docker rmi layered-image-with-architecture",
         )
