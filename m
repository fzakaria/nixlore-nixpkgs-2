From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nix-prefetch-docker: Catch unknown flags
Date: Mon, 13 Feb 2023 17:12:32 +0000
Message-ID: <216188.patch.2ed6f5fc3add@nixpkgs.nixlore.dev>
In-Reply-To: <216188@nixpkgs.nixlore.dev>
References: <216188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216188/commits/2ed6f5fc3add65cecf0a9b0d9cb2ff0cf5444034
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/nix-prefetch-docker | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/docker/nix-prefetch-docker b/pkgs/build-support/docker/nix-prefetch-docker
index 6d8d3616f63b..dcbbf6791bcf 100755
--- a/pkgs/build-support/docker/nix-prefetch-docker
+++ b/pkgs/build-support/docker/nix-prefetch-docker
@@ -69,6 +69,7 @@ for arg; do
             --quiet) QUIET=true;;
             --json) format=json;;
             --help) usage; exit;;
+            -*) echo >&2 echo "Unknown flag $arg"; usage; exit;;
             *)
                 : $((++argi))
                 case $argi in
