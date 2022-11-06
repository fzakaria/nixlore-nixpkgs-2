From: "LightQuantum" <self@lightquantum.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig: 0.9.1 -> 0.10.0
Date: Sun, 06 Nov 2022 03:08:58 +0000
Message-ID: <199807.patch.822033dd3eb6@nixpkgs.nixlore.dev>
In-Reply-To: <199807@nixpkgs.nixlore.dev>
References: <199807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199807/commits/822033dd3eb632228b15ddb4a20e0cd1be7588da
X-GitHub-Login: PhotonQuantum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://ziglang.org/download/0.10.0/release-notes.html
---
 pkgs/development/compilers/zig/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/zig/default.nix b/pkgs/development/compilers/zig/default.nix
index caba470b9a12..6b391b747fb0 100644
--- a/pkgs/development/compilers/zig/default.nix
+++ b/pkgs/development/compilers/zig/default.nix
@@ -9,18 +9,15 @@
 
 stdenv.mkDerivation rec {
   pname = "zig";
-  version = "0.9.1";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "ziglang";
     repo = pname;
     rev = version;
-    hash = "sha256-x2c4c9RSrNWGqEngio4ArW7dJjW0gg+8nqBwPcR721k=";
+    hash = "sha256-DNs937N7PLQimuM2anya4npYXcj6cyH+dRS7AiOX7tw=";
   };
 
-  # Fix index out of bounds reading RPATH (cherry-picked from 0.10-dev)
-  patches = [ ./rpath.patch ];
-
   nativeBuildInputs = [
     cmake
     llvmPackages.llvm.dev
