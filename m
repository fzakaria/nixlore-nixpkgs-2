From: "Johannes Maier" <johannes.maier@active-group.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nim: use openssl_1_1
Date: Fri, 16 Sep 2022 10:47:34 +0000
Message-ID: <191479.patch.7cbcefd91212@nixpkgs.nixlore.dev>
In-Reply-To: <191479@nixpkgs.nixlore.dev>
References: <191479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191479/commits/7cbcefd9121203d21205a8886a3694b356fd822a
X-GitHub-Login: kenranunderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This unbreaks the 'nimble' executable, and also fixes #191314.

Nim itself is already capable to work with version 3 of openssl, but
no release has been made yet.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c6e4be57dce..38ef13bcbc1a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14379,7 +14379,7 @@ with pkgs;
 
   muonlang = callPackage ../development/compilers/muonlang { };
 
-  inherit (callPackages ../development/compilers/nim { })
+  inherit (callPackages ../development/compilers/nim { openssl = openssl_1_1; })
     nim-unwrapped nimble-unwrapped nim;
   nimPackages = recurseIntoAttrs nim.pkgs;
 
