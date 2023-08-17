From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] gcc: update gccFun for deduplicated gcc expressions
Date: Thu, 17 Aug 2023 08:56:09 +0000
Message-ID: <249707.patch.74dce901aae2@nixpkgs.nixlore.dev>
In-Reply-To: <249707@nixpkgs.nixlore.dev>
References: <249707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249707/commits/74dce901aae2dd82d6ce69fb85b88ea884795200
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6369025bfd54..4ec129f540c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15669,7 +15669,7 @@ with pkgs;
     else 12;
   inherit ({
       gcc = pkgs.${"gcc${toString default-gcc-version}"};
-      gccFun = callPackage (../development/compilers/gcc + "/${toString default-gcc-version}");
+      gccFun = callPackage ../development/compilers/gcc;
     }) gcc gccFun;
   gcc-unwrapped = gcc.cc;
 
@@ -15770,6 +15770,7 @@ with pkgs;
       cc = gccFun {
         # copy-pasted
         inherit noSysDirs;
+        majorMinorVersion = toString default-gcc-version;
 
         reproducibleBuild = true;
         profiledCompiler = false;
