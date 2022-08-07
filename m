From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] go: remove unneeded inputs
Date: Sun, 07 Aug 2022 21:57:23 +0000
Message-ID: <185604.patch.19ada9d251ef@nixpkgs.nixlore.dev>
In-Reply-To: <185604@nixpkgs.nixlore.dev>
References: <185604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185604/commits/19ada9d251ef35483ecdfc963d2df5a6ec9f453a
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.18.nix | 8 +-------
 pkgs/development/compilers/go/1.19.nix | 8 +-------
 2 files changed, 2 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/compilers/go/1.18.nix b/pkgs/development/compilers/go/1.18.nix
index fc19e4526882..d12bd3984d18 100644
--- a/pkgs/development/compilers/go/1.18.nix
+++ b/pkgs/development/compilers/go/1.18.nix
@@ -4,11 +4,6 @@
 , tzdata
 , substituteAll
 , iana-etc
-, which
-, pkg-config
-, procps
-, pcre
-, cacert
 , Security
 , Foundation
 , xcbuild
@@ -53,8 +48,7 @@ stdenv.mkDerivation rec {
   };
 
   strictDeps = true;
-  nativeBuildInputs = [ which pkg-config procps ];
-  buildInputs = [ cacert pcre ]
+  buildInputs = [ ]
     ++ lib.optionals stdenv.isLinux [ stdenv.cc.libc.out ]
     ++ lib.optionals (stdenv.hostPlatform.libc == "glibc") [ stdenv.cc.libc.static ];
 
diff --git a/pkgs/development/compilers/go/1.19.nix b/pkgs/development/compilers/go/1.19.nix
index 565e68d5e35a..4fc48b8dea18 100644
--- a/pkgs/development/compilers/go/1.19.nix
+++ b/pkgs/development/compilers/go/1.19.nix
@@ -4,11 +4,6 @@
 , tzdata
 , substituteAll
 , iana-etc
-, which
-, pkg-config
-, procps
-, pcre
-, cacert
 , Security
 , Foundation
 , xcbuild
@@ -53,8 +48,7 @@ stdenv.mkDerivation rec {
   };
 
   strictDeps = true;
-  nativeBuildInputs = [ which pkg-config procps ];
-  buildInputs = [ cacert pcre ]
+  buildInputs = [ ]
     ++ lib.optionals stdenv.isLinux [ stdenv.cc.libc.out ]
     ++ lib.optionals (stdenv.hostPlatform.libc == "glibc") [ stdenv.cc.libc.static ];
 
