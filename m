From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: enable libgomp for musl targets
Date: Mon, 23 Aug 2021 03:52:21 +0000
Message-ID: <135360.patch.ccc96a4c4446@nixpkgs.nixlore.dev>
In-Reply-To: <135360@nixpkgs.nixlore.dev>
References: <135360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135360/commits/ccc96a4c44467af2b74557ca8e70138bc3a922ff
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libgomp has been disabled on musl since musl support was first added to
nixpkgs (15d401dcfa24ca91f26f1bfb69c4a5eaf0f46aeb), but seems to work
fine. Tested down to gcc 6 (gcc 4.8 already doesn't build for musl)
---
 pkgs/development/compilers/gcc/common/configure-flags.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index 4686a387712f..000174a38bb8 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -93,6 +93,7 @@ let
       # libsanitizer requires netrom/netrom.h which is not
       # available in uclibc.
       "--disable-libsanitizer"
+    ] ++ lib.optionals (targetPlatform.libc == "uclibc") [
       # In uclibc cases, libgomp needs an additional '-ldl'
       # and as I don't know how to pass it, I disable libgomp.
       "--disable-libgomp"
