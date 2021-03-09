From: "Chris Roberts" <chris.roberts@flightaware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools: Do not lowercase image tag in buildImage
Date: Tue, 09 Mar 2021 09:07:52 +0000
Message-ID: <115491.patch.00996b5e03f3@nixpkgs.nixlore.dev>
In-Reply-To: <115491@nixpkgs.nixlore.dev>
References: <115491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115491/commits/00996b5e03f33bebafc2b17c41a175d3726a9bde
X-GitHub-Login: NasaGeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #115455
---
 pkgs/build-support/docker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 4d57b3991998..e9014a889540 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -518,9 +518,9 @@ rec {
         };
       result = runCommand "docker-image-${baseName}.tar.gz" {
         nativeBuildInputs = [ jshon pigz coreutils findutils jq moreutils ];
-        # Image name and tag must be lowercase
+        # Image name must be lowercase
         imageName = lib.toLower name;
-        imageTag = if tag == null then "" else lib.toLower tag;
+        imageTag = if tag == null then "" else tag;
         inherit fromImage baseJson;
         layerClosure = writeReferencesToFile layer;
         passthru.buildArgs = args;
