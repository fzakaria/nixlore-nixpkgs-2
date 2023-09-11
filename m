From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] WIP
Date: Mon, 11 Sep 2023 18:51:18 +0000
Message-ID: <254600.patch.9ddd8c5d3346@nixpkgs.nixlore.dev>
In-Reply-To: <254600@nixpkgs.nixlore.dev>
References: <254600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254600/commits/9ddd8c5d33469dfe5e04986dae85f02d66f21f57
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/eza/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/eza/default.nix b/pkgs/tools/misc/eza/default.nix
index 6d4951ca4c79..adc17f2dad90 100644
--- a/pkgs/tools/misc/eza/default.nix
+++ b/pkgs/tools/misc/eza/default.nix
@@ -10,12 +10,11 @@
 , Security
 , libiconv
 , installShellFiles
+  # once eza upstream gets support for setting up a compatibilty symlink for exa, we should change
+  # the handling here from postInstall to passing the required argument to the builder.
 , exaAlias ? true
 }:
 
-# once eza upstream gets support for setting up a compatibilty symlink for exa, we should change
-# the handling here from postInstall to passing the required argument to the builder.
-
 rustPlatform.buildRustPackage rec {
   pname = "eza";
   version = "0.11.0";
