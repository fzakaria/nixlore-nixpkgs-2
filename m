From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] linuxPackages.xone: simplify sourceRoot
Date: Sat, 12 Aug 2023 08:39:17 +0000
Message-ID: <248683.patch.5a0f953d9ffe@nixpkgs.nixlore.dev>
In-Reply-To: <248683@nixpkgs.nixlore.dev>
References: <248683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248683/commits/5a0f953d9ffe5c40df263ccccffa647a86729f5a
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/xone/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/xone/default.nix b/pkgs/os-specific/linux/xone/default.nix
index da0ae54e560f..c46563a36c6f 100644
--- a/pkgs/os-specific/linux/xone/default.nix
+++ b/pkgs/os-specific/linux/xone/default.nix
@@ -20,9 +20,7 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  setSourceRoot = ''
-    export sourceRoot=$(pwd)/source
-  '';
+  sourceRoot = src.name;
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
