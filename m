From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] go_1_17: fix pkgsCross.raspberryPi.pkgsBuildHost.go_1_17
Date: Sun, 17 Jul 2022 12:40:42 +0000
Message-ID: <181839.patch.2900d63acff2@nixpkgs.nixlore.dev>
In-Reply-To: <181839@nixpkgs.nixlore.dev>
References: <181839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181839/commits/2900d63acff23b5f2105cb9826ab25fd67e4bf40
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib/libpthread.so: file not recognized: file format not recognized

it appears that those aren't needed anymore since go builds

they were added in PR 23122, i don't know why

(cherry picked from commit 42720944630c80ce8218c32d41e49f88b1019ea8)
---
 pkgs/development/compilers/go/1.17.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/go/1.17.nix b/pkgs/development/compilers/go/1.17.nix
index 2c673b7dd4ed..f54452e338fa 100644
--- a/pkgs/development/compilers/go/1.17.nix
+++ b/pkgs/development/compilers/go/1.17.nix
@@ -69,9 +69,7 @@ stdenv.mkDerivation rec {
 
   # perl is used for testing go vet
   nativeBuildInputs = [ perl which pkg-config procps ];
-  buildInputs = [ cacert pcre ]
-    ++ lib.optionals stdenv.isLinux [ stdenv.cc.libc.out ]
-    ++ lib.optionals (stdenv.hostPlatform.libc == "glibc") [ stdenv.cc.libc.static ];
+  buildInputs = [ cacert pcre ];
 
   propagatedBuildInputs = lib.optionals stdenv.isDarwin [ xcbuild ];
 
