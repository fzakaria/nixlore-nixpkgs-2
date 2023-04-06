From: "Val Lorentz" <progval+git+nix@progval.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mrustc-bootstrap: Fix linker error caused by libstdc++ version mismatch
Date: Thu, 06 Apr 2023 09:31:43 +0000
Message-ID: <224970.patch.3c00d2ee2bbe@nixpkgs.nixlore.dev>
In-Reply-To: <224970@nixpkgs.nixlore.dev>
References: <224970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224970/commits/3c00d2ee2bbe3e04dcace7fec9ae3e100f68f138
X-GitHub-Login: progval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61376cb4baec..f9f05fedd788 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15928,7 +15928,6 @@ with pkgs;
   mrustc = callPackage ../development/compilers/mrustc { };
   mrustc-minicargo = callPackage ../development/compilers/mrustc/minicargo.nix { };
   mrustc-bootstrap = callPackage ../development/compilers/mrustc/bootstrap.nix {
-    stdenv = gcc10StdenvCompat;
     openssl = openssl_1_1;
   };
 
