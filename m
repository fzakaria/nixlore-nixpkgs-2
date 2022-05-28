From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mit-scheme: stdenv -> gcc10Stdenv
Date: Sat, 28 May 2022 14:12:53 +0000
Message-ID: <175133.patch.4030a077fc55@nixpkgs.nixlore.dev>
In-Reply-To: <175133@nixpkgs.nixlore.dev>
References: <175133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175133/commits/4030a077fc55a68ae33ba7c49c0b0b69ab5fa6d0
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cdfcf5ff5266..eaa9ddce9787 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13503,6 +13503,7 @@ with pkgs;
   mint = callPackage ../development/compilers/mint { };
 
   mitscheme = callPackage ../development/compilers/mit-scheme {
+    stdenv = if stdenv.cc.isGNU then gcc10Stdenv else stdenv;
     texLive = texlive.combine { inherit (texlive) scheme-small epsf texinfo; };
   };
 
