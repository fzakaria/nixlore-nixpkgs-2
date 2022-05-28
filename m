From: "Daniel Thwaites" <danthwaites30@btinternet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipfs: build with openssl
Date: Sat, 28 May 2022 10:15:27 +0000
Message-ID: <175105.patch.5ac9f8ef59f1@nixpkgs.nixlore.dev>
In-Reply-To: <175105@nixpkgs.nixlore.dev>
References: <175105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175105/commits/5ac9f8ef59f1650d35743d16ce6b999e4ee8cabb
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the readme:
Building with OpenSSL should significantly reduce the background
CPU usage on nodes that frequently make or receive new connections.
---
 pkgs/applications/networking/ipfs/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/ipfs/default.nix b/pkgs/applications/networking/ipfs/default.nix
index e501137fa838..f0a3aaa3ba11 100644
--- a/pkgs/applications/networking/ipfs/default.nix
+++ b/pkgs/applications/networking/ipfs/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchurl, nixosTests }:
+{ lib, buildGoModule, fetchurl, nixosTests, openssl, pkg-config }:
 
 buildGoModule rec {
   pname = "ipfs";
@@ -25,6 +25,10 @@ buildGoModule rec {
 
   subPackages = [ "cmd/ipfs" ];
 
+  buildInputs = [ openssl ];
+  nativeBuildInputs = [ pkg-config ];
+  tags = [ "openssl" ];
+
   passthru.tests.ipfs = nixosTests.ipfs;
 
   vendorSha256 = null;
