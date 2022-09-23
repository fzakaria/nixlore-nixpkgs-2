From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtualisation.docker: require docker.service for docker-prune.service
Date: Fri, 23 Sep 2022 13:16:43 +0000
Message-ID: <192614.patch.024842f413ec@nixpkgs.nixlore.dev>
In-Reply-To: <192614@nixpkgs.nixlore.dev>
References: <192614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192614/commits/024842f413ec008093cfa30540947c0984d69c32
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

else docker-prune fails when docker is not launched. Adjusted the test as well
---
 nixos/modules/virtualisation/docker.nix | 2 ++
 nixos/tests/docker.nix                  | 1 +
 2 files changed, 3 insertions(+)

diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
index 66c94f30088f..d9bd10ba1fc8 100644
--- a/nixos/modules/virtualisation/docker.nix
+++ b/nixos/modules/virtualisation/docker.nix
@@ -221,6 +221,8 @@ in
         '';
 
         startAt = optional cfg.autoPrune.enable cfg.autoPrune.dates;
+        after = [ "docker.service" ];
+        requires = [ "docker.service" ];
       };
 
       assertions = [
diff --git a/nixos/tests/docker.nix b/nixos/tests/docker.nix
index dee7480eb4a9..93baa198088b 100644
--- a/nixos/tests/docker.nix
+++ b/nixos/tests/docker.nix
@@ -11,6 +11,7 @@ import ./make-test-python.nix ({ pkgs, ...} : {
       { pkgs, ... }:
         {
           virtualisation.docker.enable = true;
+          virtualisation.docker.autoPrune.enable = true;
           virtualisation.docker.package = pkgs.docker;
 
           users.users = {
