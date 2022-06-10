From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/58] mitscheme: stdenv -> gcc10Stdenv
Date: Fri, 10 Jun 2022 02:28:04 +0000
Message-ID: <177119.patch.c5fc385bfacc@nixpkgs.nixlore.dev>
In-Reply-To: <177119@nixpkgs.nixlore.dev>
References: <177119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177119/commits/c5fc385bfacc4ec76552e8b68e9eb1140174382b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7976cdf59e6ab91cbab01c8c560847ff19e3772d)
---
 pkgs/top-level/all-packages.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f8cacdb203b8..c22413a99b02 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13478,9 +13478,8 @@ with pkgs;
 
   mint = callPackage ../development/compilers/mint { };
 
-  mitscheme = callPackage ../development/compilers/mit-scheme {
-    texLive = texlive.combine { inherit (texlive) scheme-small epsf texinfo; };
-  };
+  mitscheme = callPackage ../development/compilers/mit-scheme
+    { stdenv = gcc10StdenvCompat; texLive = texlive.combine { inherit (texlive) scheme-small epsf texinfo; }; };
 
   mitschemeX11 = mitscheme.override {
     enableX11 = true;
