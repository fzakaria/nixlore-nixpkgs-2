From: "Andrew Brooks" <andrewgrantbrooks@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] dockerTools: Specify 'latest' tag for repeated layer test image
Date: Wed, 08 Mar 2023 17:56:05 +0000
Message-ID: <220179.patch.6f2589f3106e@nixpkgs.nixlore.dev>
In-Reply-To: <220179@nixpkgs.nixlore.dev>
References: <220179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220179/commits/6f2589f3106ea67d79c84d11391a3c7d73e91bd6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 298c543e55284a3be8e8785302883fb873e005af)
---
 nixos/tests/docker-tools.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
index 3c299e486d86..70cce6dcb763 100644
--- a/nixos/tests/docker-tools.nix
+++ b/nixos/tests/docker-tools.nix
@@ -39,6 +39,7 @@ let
     in pkgs.dockerTools.buildImage {
       fromImage = repeatedRootfsDiffs;
       name = "repeated-layer-test";
+      tag = "latest";
       copyToRoot = pkgs.bash;
       # A runAsRoot script is required to force previous layers to be unpacked
       runAsRoot = ''
