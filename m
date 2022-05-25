From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] go_1_18: fix pkgsCross.raspberryPi.pkgsBuildHost.go_1_18
Date: Wed, 25 May 2022 21:01:29 +0000
Message-ID: <174612.patch.6e4a11f457ef@nixpkgs.nixlore.dev>
In-Reply-To: <174612@nixpkgs.nixlore.dev>
References: <174612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174612/commits/6e4a11f457ef699741606fb0e143fa4854a13382
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib/libpthread.so: file not recognized: file format not recognized
---
 pkgs/development/compilers/go/1.18.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/go/1.18.nix b/pkgs/development/compilers/go/1.18.nix
index 54982abea380..6f6e690e3545 100644
--- a/pkgs/development/compilers/go/1.18.nix
+++ b/pkgs/development/compilers/go/1.18.nix
@@ -67,9 +67,12 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-LETQPqLDQJITerkZumAvLCYaA40I60aFKKPzoo5WZ+I=";
   };
 
+  strictDeps = true;
   # perl is used for testing go vet
   nativeBuildInputs = [ perl which pkg-config procps ];
-  buildInputs = [ cacert pcre ];
+  buildInputs = [ cacert pcre ]
+    ++ lib.optionals stdenv.isLinux [ stdenv.cc.libc.out ]
+    ++ lib.optionals (stdenv.hostPlatform.libc == "glibc") [ stdenv.cc.libc.static ];
 
   propagatedBuildInputs = lib.optionals stdenv.isDarwin [ xcbuild ];
 
