From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/79] nixos/containers-next: fix eval
Date: Tue, 05 Oct 2021 19:46:59 +0000
Message-ID: <140669.patch.a33d4ca7841f@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/a33d4ca7841fd8e022fc6861b9158e499fe4c3db
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/containers-next/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/containers-next/default.nix b/nixos/modules/virtualisation/containers-next/default.nix
index a5772e4971d5..935e0acca646 100644
--- a/nixos/modules/virtualisation/containers-next/default.nix
+++ b/nixos/modules/virtualisation/containers-next/default.nix
@@ -140,7 +140,7 @@ let
 
   mkImage = name: config:
     { container = import "${toString config.nixpkgs}/nixos/lib/eval-config.nix" {
-        system = pkgs.system;
+        system = pkgs.stdenv.hostPlatform.system;
         modules = [
           ./container-profile.nix
           ({ pkgs, ... }: {
