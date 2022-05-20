From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: if langAda then propagate brokenness from gnatboot
Date: Fri, 20 May 2022 22:19:00 +0000
Message-ID: <173813.patch.b0b778ccb706@nixpkgs.nixlore.dev>
In-Reply-To: <173813@nixpkgs.nixlore.dev>
References: <173813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173813/commits/b0b778ccb706a041a4a827f651202ffb863fa2a7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/10/default.nix | 2 +-
 pkgs/development/compilers/gcc/11/default.nix | 2 +-
 pkgs/development/compilers/gcc/12/default.nix | 2 +-
 pkgs/development/compilers/gcc/9/default.nix  | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/gcc/10/default.nix b/pkgs/development/compilers/gcc/10/default.nix
index 88d4831812fd..86b557415022 100644
--- a/pkgs/development/compilers/gcc/10/default.nix
+++ b/pkgs/development/compilers/gcc/10/default.nix
@@ -286,7 +286,7 @@ stdenv.mkDerivation ({
     '';
 
     maintainers = lib.teams.gcc.members;
-
+    broken = langAda && gnatboot.meta.broken;
     platforms = lib.platforms.unix;
     badPlatforms = [ "aarch64-darwin" ];
   };
diff --git a/pkgs/development/compilers/gcc/11/default.nix b/pkgs/development/compilers/gcc/11/default.nix
index 607c9eeac2f0..74b41261dd59 100644
--- a/pkgs/development/compilers/gcc/11/default.nix
+++ b/pkgs/development/compilers/gcc/11/default.nix
@@ -292,7 +292,7 @@ stdenv.mkDerivation ({
     '';
 
     maintainers = lib.teams.gcc.members;
-
+    broken = langAda && gnatboot.meta.broken;
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/development/compilers/gcc/12/default.nix b/pkgs/development/compilers/gcc/12/default.nix
index 4f2da6903d30..ce28878ab21a 100644
--- a/pkgs/development/compilers/gcc/12/default.nix
+++ b/pkgs/development/compilers/gcc/12/default.nix
@@ -280,7 +280,7 @@ stdenv.mkDerivation ({
     '';
 
     maintainers = lib.teams.gcc.members;
-
+    broken = langAda && gnatboot.meta.broken;
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/development/compilers/gcc/9/default.nix b/pkgs/development/compilers/gcc/9/default.nix
index 2ecfa1bb1cf0..5c915ea41073 100644
--- a/pkgs/development/compilers/gcc/9/default.nix
+++ b/pkgs/development/compilers/gcc/9/default.nix
@@ -305,7 +305,7 @@ stdenv.mkDerivation ({
     '';
 
     maintainers = lib.teams.gcc.members;
-
+    broken = langAda && gnatboot.meta.broken;
     platforms = lib.platforms.unix;
     badPlatforms = [ "aarch64-darwin" ];
   };
