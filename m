From: "Paul Peregud" <paulperegud@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/networking/bee/default.nix
Date: Tue, 30 Jun 2020 11:08:02 +0000
Message-ID: <91825.patch.497e07e9a326@nixpkgs.nixlore.dev>
In-Reply-To: <91825@nixpkgs.nixlore.dev>
References: <91825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91825/commits/497e07e9a3263015ae65b23de9f3bc018ac68785
X-GitHub-Login: paulperegud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/networking/bee/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/bee/default.nix b/pkgs/applications/networking/bee/default.nix
index 95e392d6d076..7812a3f88d00 100644
--- a/pkgs/applications/networking/bee/default.nix
+++ b/pkgs/applications/networking/bee/default.nix
@@ -4,12 +4,6 @@ buildGoModule rec {
   pname = "bee";
   version = "0.1.0";
 
-  subPackages = [
-    "cmd/bee"
-  ];
-
-  vendorSha256 = "1a9fmf5c3asvylcb0ixlwb6jk2z5hzdaa6yffg1pjvq9rx92jbjy";
-
   src = fetchFromGitHub {
     owner = "ethersphere";
     repo = "bee";
@@ -17,6 +11,10 @@ buildGoModule rec {
     sha256 = "1iwwhs2zm8ml484sc0d7smmmp1x893zjafr1mnaswl8pxg0lnm2l";
   };
 
+  vendorSha256 = "1a9fmf5c3asvylcb0ixlwb6jk2z5hzdaa6yffg1pjvq9rx92jbjy";
+
+  subPackages = [ "cmd/bee" ];  
+
   meta = with stdenv.lib; {
     homepage = "https://swarm-gateways.net/bzz:/docs.swarm.eth/";
     description = "Ethereum Swarm Bee";
