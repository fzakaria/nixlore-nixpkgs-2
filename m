From: "Giulio De Pasquale" <depasquale+git@giugl.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Disable Z3 by default
Date: Tue, 08 Mar 2022 12:27:14 +0000
Message-ID: <163314.patch.30d8683f6ac9@nixpkgs.nixlore.dev>
In-Reply-To: <163314@nixpkgs.nixlore.dev>
References: <163314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163314/commits/30d8683f6ac99429a1f1c4e4d0721945deb92204
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/10/llvm/default.nix | 2 +-
 pkgs/development/compilers/llvm/11/llvm/default.nix | 2 +-
 pkgs/development/compilers/llvm/12/llvm/default.nix | 2 +-
 pkgs/development/compilers/llvm/13/llvm/default.nix | 2 +-
 pkgs/development/compilers/llvm/14/llvm/default.nix | 2 +-
 5 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/llvm/10/llvm/default.nix b/pkgs/development/compilers/llvm/10/llvm/default.nix
index 64d64aeebace..08598be399c7 100644
--- a/pkgs/development/compilers/llvm/10/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/10/llvm/default.nix
@@ -22,7 +22,7 @@
   || stdenv.isAarch32 # broken for the armv7l builder
 )
 , enablePolly ? true
-, enableZ3 ? (stdenv.hostPlatform == stdenv.buildPlatform) # enable Z3 only if not cross-compiling
+, enableZ3 ? false # TODO: if enabled, this flag is not safe to use when cross-compiling
 }:
 
 let
diff --git a/pkgs/development/compilers/llvm/11/llvm/default.nix b/pkgs/development/compilers/llvm/11/llvm/default.nix
index 32c273acf33a..d9445b1b53c6 100644
--- a/pkgs/development/compilers/llvm/11/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/11/llvm/default.nix
@@ -22,7 +22,7 @@
   || stdenv.isAarch32 # broken for the armv7l builder
 )
 , enablePolly ? false # TODO should be on by default
-, enableZ3 ? (stdenv.hostPlatform == stdenv.buildPlatform) # enable Z3 only if not cross-compiling
+, enableZ3 ? false # TODO: if enabled, this flag is not safe to use when cross-compiling
 }:
 
 let
diff --git a/pkgs/development/compilers/llvm/12/llvm/default.nix b/pkgs/development/compilers/llvm/12/llvm/default.nix
index ec02328dd4f8..46f31e8bc23f 100644
--- a/pkgs/development/compilers/llvm/12/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/12/llvm/default.nix
@@ -22,7 +22,7 @@
   || stdenv.isAarch32 # broken for the armv7l builder
 )
 , enablePolly ? false
-, enableZ3 ? (stdenv.hostPlatform == stdenv.buildPlatform) # enable Z3 only if not cross-compiling
+, enableZ3 ? false # TODO: if enabled, this flag is not safe to use when cross-compiling
 }:
 
 let
diff --git a/pkgs/development/compilers/llvm/13/llvm/default.nix b/pkgs/development/compilers/llvm/13/llvm/default.nix
index ecbcc353480e..fa0d93f70356 100644
--- a/pkgs/development/compilers/llvm/13/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/13/llvm/default.nix
@@ -23,7 +23,7 @@
   || stdenv.isAarch32 # broken for the armv7l builder
 )
 , enablePolly ? false
-, enableZ3 ? (stdenv.hostPlatform == stdenv.buildPlatform) # enable Z3 only if not cross-compiling
+, enableZ3 ? false # TODO: if enabled, this flag is not safe to use when cross-compiling
 }:
 
 let
diff --git a/pkgs/development/compilers/llvm/14/llvm/default.nix b/pkgs/development/compilers/llvm/14/llvm/default.nix
index 8af0a4ce8a7d..e23a74ed8cdf 100644
--- a/pkgs/development/compilers/llvm/14/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/14/llvm/default.nix
@@ -24,7 +24,7 @@
   || stdenv.isAarch32 # broken for the armv7l builder
 )
 , enablePolly ? false
-, enableZ3 ? (stdenv.hostPlatform == stdenv.buildPlatform) # enable Z3 only if not cross-compiling
+, enableZ3 ? false # TODO: if enabled, this flag is not safe to use when cross-compiling
 } @args:
 
 let
