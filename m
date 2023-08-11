From: "Jorropo" <jorropo.pgm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubo: remove openssl from the build
Date: Fri, 11 Aug 2023 00:37:08 +0000
Message-ID: <248441.patch.73b773d57469@nixpkgs.nixlore.dev>
In-Reply-To: <248441@nixpkgs.nixlore.dev>
References: <248441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248441/commits/73b773d57469c17ca5f757908658260e20258bcc
X-GitHub-Login: Jorropo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We removed openssl support from go-libp2p and thus Kubo:
- https://github.com/libp2p/go-libp2p/issues/1952

Now we exclusively on the options provided by the golang std librairy.
The openssl tag is now a noop, having it does not cause any harm except
making nixos install openssl for no reason while using kubo but I guess
many systems already build openssl but might as well not have it.
---
 pkgs/applications/networking/kubo/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/networking/kubo/default.nix b/pkgs/applications/networking/kubo/default.nix
index 3f32abbd8fdc..dccd827b1295 100644
--- a/pkgs/applications/networking/kubo/default.nix
+++ b/pkgs/applications/networking/kubo/default.nix
@@ -25,10 +25,6 @@ buildGoModule rec {
 
   subPackages = [ "cmd/ipfs" ];
 
-  buildInputs = [ openssl ];
-  nativeBuildInputs = [ pkg-config ];
-  tags = [ "openssl" ];
-
   passthru.tests.kubo = nixosTests.kubo;
 
   vendorSha256 = null;
