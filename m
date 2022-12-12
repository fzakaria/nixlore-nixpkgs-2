From: "Jack Kelly" <jack@jackkelly.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wolfssl: fix hash
Date: Mon, 12 Dec 2022 22:47:16 +0000
Message-ID: <205848.patch.8bb14c8afe27@nixpkgs.nixlore.dev>
In-Reply-To: <205848@nixpkgs.nixlore.dev>
References: <205848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205848/commits/8bb14c8afe276ee059ad1ea87ce45c81977b034b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous hash corresponded to wolfssl-5.5.2, but it looks like
everyone was getting cache hits on the built outputs and nobody
noticed.

(cherry picked from commit 9adcaceb2c408baa4e3721375dc26eff01936d6a)
---
 pkgs/development/libraries/wolfssl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/wolfssl/default.nix b/pkgs/development/libraries/wolfssl/default.nix
index 580af7235e05..e61a6f6c3931 100644
--- a/pkgs/development/libraries/wolfssl/default.nix
+++ b/pkgs/development/libraries/wolfssl/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     owner = "wolfSSL";
     repo = "wolfssl";
     rev = "v${version}-stable";
-    hash = "sha256-d8DDyEsK35WK7c0udZI5HxQLO+mbod8hlbSoa3IWWS0=";
+    hash = "sha256-36L7kZ9Dqp3pDjodqELBdSBFwrf+GnRP7KNFYrRUCuU=";
   };
 
   postPatch = ''
