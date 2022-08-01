From: "Sylvain Fankhauser" <sephi@fhtagn.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] securefs: compile with clang
Date: Mon, 01 Aug 2022 19:15:21 +0000
Message-ID: <184623.patch.a87cd27054e6@nixpkgs.nixlore.dev>
In-Reply-To: <184623@nixpkgs.nixlore.dev>
References: <184623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184623/commits/a87cd27054e6ebc73c4b390d313e70191a825929
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

securefs always exits with an "invalid password" error when compiled with
the latest GCC version. Upstream confirmed the fix is to build with
clang:
https://github.com/netheril96/securefs/issues/124#issuecomment-962618957
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5d5e966accc3..d8233470befd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10528,7 +10528,9 @@ with pkgs;
 
   secp256k1 = callPackage ../tools/security/secp256k1 { };
 
-  securefs = callPackage ../tools/filesystems/securefs { };
+  securefs = callPackage ../tools/filesystems/securefs {
+    stdenv = clangStdenv;
+  };
 
   seehecht = callPackage ../tools/text/seehecht { };
 
