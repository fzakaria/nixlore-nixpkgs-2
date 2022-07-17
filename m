From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] go_1_17: fix pkgsCross.raspberryPi.pkgsBuildHost.go_1_17
Date: Sun, 17 Jul 2022 12:40:44 +0000
Message-ID: <181839.patch.2f4286aa463d@nixpkgs.nixlore.dev>
In-Reply-To: <181839@nixpkgs.nixlore.dev>
References: <181839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181839/commits/2f4286aa463ddf8191ab3be98a1373879714a0c2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib/libpthread.so: file not recognized: file format not recognized

(cherry picked from commit addc94bee790e62f695742ea8668fdaceb720b41)
---
 pkgs/development/compilers/go/1.17.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/go/1.17.nix b/pkgs/development/compilers/go/1.17.nix
index f54452e338fa..a2c0d3d16b91 100644
--- a/pkgs/development/compilers/go/1.17.nix
+++ b/pkgs/development/compilers/go/1.17.nix
@@ -67,9 +67,12 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-KZ5VrzDxVpGwFdjc+OyuckEkElaeWy7OIDYXU6RW8vk=";
   };
 
+  strictDeps = true;
   # perl is used for testing go vet
   nativeBuildInputs = [ perl which pkg-config procps ];
-  buildInputs = [ cacert pcre ];
+  buildInputs = [ cacert pcre ]
+    ++ lib.optionals stdenv.isLinux [ stdenv.cc.libc.out ]
+    ++ lib.optionals (stdenv.hostPlatform.libc == "glibc") [ stdenv.cc.libc.static ];
 
   propagatedBuildInputs = lib.optionals stdenv.isDarwin [ xcbuild ];
 
