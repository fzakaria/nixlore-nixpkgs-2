From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxen: mark as broken for x86_64
Date: Mon, 11 Jul 2022 14:19:53 +0000
Message-ID: <181115.patch.9a762ed2d4c6@nixpkgs.nixlore.dev>
In-Reply-To: <181115@nixpkgs.nixlore.dev>
References: <181115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181115/commits/9a762ed2d4c67b4f8ea058637e5dcd838a8e87dc
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package does not currently build on x86_64
---
 pkgs/applications/blockchains/oxen/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/blockchains/oxen/default.nix b/pkgs/applications/blockchains/oxen/default.nix
index 773071c0499e..63951dec97b2 100644
--- a/pkgs/applications/blockchains/oxen/default.nix
+++ b/pkgs/applications/blockchains/oxen/default.nix
@@ -63,6 +63,8 @@ stdenv.mkDerivation rec {
     license = licenses.bsd3;
     platforms = platforms.all;
     maintainers = [ maintainers.viric ];
-    broken = stdenv.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/oxen.x86_64-darwin
+    # never built on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/oxen.x86_64-darwin
+    # or                   https://hydra.nixos.org/job/nixos/release-22.05/nixpkgs.oxen.x86_64-linux
+    broken = stdenv.isDarwin || stdenv.isx86_64;
   };
 }
