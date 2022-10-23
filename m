From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starfetch: fix build on darwin
Date: Sun, 23 Oct 2022 04:25:14 +0000
Message-ID: <197320.patch.090b67c4c6d9@nixpkgs.nixlore.dev>
In-Reply-To: <197320@nixpkgs.nixlore.dev>
References: <197320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197320/commits/090b67c4c6d978cdfe4e0f9c84007d63d1ee965a
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/starfetch/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/starfetch/default.nix b/pkgs/tools/misc/starfetch/default.nix
index b8f28625b3aa..d8d07df2d6e8 100755
--- a/pkgs/tools/misc/starfetch/default.nix
+++ b/pkgs/tools/misc/starfetch/default.nix
@@ -13,6 +13,8 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace src/starfetch.cpp --replace /usr/local/ $out/
+  '' + lib.optionalString stdenv.cc.isClang ''
+    substituteInPlace makefile --replace g++ clang++
   '';
 
   installPhase = ''
