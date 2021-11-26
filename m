From: "Vikram Narayanan" <vikram186@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] boost: Add assertion for versions < 1.68.0
Date: Fri, 26 Nov 2021 07:40:21 +0000
Message-ID: <147462.patch.2007b6f22545@nixpkgs.nixlore.dev>
In-Reply-To: <147462@nixpkgs.nixlore.dev>
References: <147462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147462/commits/2007b6f22545fa798f4804ed803ef9be7a92144d
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/boost/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index fdc8f7c21f18..67133ac85d65 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -21,6 +21,7 @@
 
 # Attributes inherit from specific versions
 , version, src
+, python3
 , ...
 }:
 
@@ -30,6 +31,9 @@ assert enableShared || enableStatic;
 # Python isn't supported when cross-compiling
 assert enablePython -> stdenv.hostPlatform == stdenv.buildPlatform;
 assert enableNumpy -> enablePython;
+# Boost < 1.67 cannot be built with python3
+# https://github.com/boostorg/python/commit/660487c43fde76f3e64f1cb2e644500da92fe582
+assert enablePython && (python == python3) -> (lib.versionAtLeast version "1.68.0");
 
 # Boost <1.69 can't be build with clang >8, because pth was removed
 assert with lib; ((toolset == "clang" && !(versionOlder stdenv.cc.version "8.0.0")) -> !(versionOlder version "1.69"));
