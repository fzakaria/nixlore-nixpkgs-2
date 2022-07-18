From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/40] go_1_18: fix pkgsCross.raspberryPi.pkgsBuildHost.go_1_18
Date: Mon, 18 Jul 2022 08:44:38 +0000
Message-ID: <181922.patch.dd78fb756beb@nixpkgs.nixlore.dev>
In-Reply-To: <181922@nixpkgs.nixlore.dev>
References: <181922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181922/commits/dd78fb756beb68050c4514c4108a2cb8c92b6020
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib/libpthread.so: file not recognized: file format not recognized

it appears that those aren't needed anymore since go builds

they were added in PR 23122, i don't know why

(cherry picked from commit 5d4da876dee491499a4e7d8838b9b550e248aa32)
---
 pkgs/development/compilers/go/1.18.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/go/1.18.nix b/pkgs/development/compilers/go/1.18.nix
index 48ca47321cdc..54982abea380 100644
--- a/pkgs/development/compilers/go/1.18.nix
+++ b/pkgs/development/compilers/go/1.18.nix
@@ -69,9 +69,7 @@ stdenv.mkDerivation rec {
 
   # perl is used for testing go vet
   nativeBuildInputs = [ perl which pkg-config procps ];
-  buildInputs = [ cacert pcre ]
-    ++ lib.optionals stdenv.isLinux [ stdenv.cc.libc.out ]
-    ++ lib.optionals (stdenv.hostPlatform.libc == "glibc") [ stdenv.cc.libc.static ];
+  buildInputs = [ cacert pcre ];
 
   propagatedBuildInputs = lib.optionals stdenv.isDarwin [ xcbuild ];
 
