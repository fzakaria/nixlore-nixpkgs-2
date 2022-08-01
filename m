From: "Sylvain Fankhauser" <sephi@fhtagn.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] securefs: compile with clang
Date: Mon, 01 Aug 2022 21:12:42 +0000
Message-ID: <184632.patch.d9cba9061f9a@nixpkgs.nixlore.dev>
In-Reply-To: <184632@nixpkgs.nixlore.dev>
References: <184632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184632/commits/d9cba9061f9a0bba516eeff9696aa35e1fb7664d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

securefs always exits with an "invalid password" error when compiled with
the latest GCC version. Upstream confirmed the fix is to build with
clang:
https://github.com/netheril96/securefs/issues/124#issuecomment-962618957

(cherry picked from commit a87cd27054e6ebc73c4b390d313e70191a825929)
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d32466c83f7..86b678a7f1cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10188,7 +10188,9 @@ with pkgs;
 
   secp256k1 = callPackage ../tools/security/secp256k1 { };
 
-  securefs = callPackage ../tools/filesystems/securefs { };
+  securefs = callPackage ../tools/filesystems/securefs {
+    stdenv = clangStdenv;
+  };
 
   seexpr = callPackage ../development/compilers/seexpr { };
 
