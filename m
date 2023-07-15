From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gcc: if withoutTargetLibc && isS390, add "--enable-initfini-array"
Date: Sat, 15 Jul 2023 09:42:56 +0000
Message-ID: <243620.patch.2b762198e537@nixpkgs.nixlore.dev>
In-Reply-To: <243620@nixpkgs.nixlore.dev>
References: <243620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243620/commits/2b762198e5372a42700861c963aee3623639c868
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #243614
---
 pkgs/development/compilers/gcc/common/configure-flags.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index a60a3380ea25..6b721cdb7b30 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -70,6 +70,11 @@ let
       "--disable-libatomic" # requires libc
       "--disable-decimal-float" # requires libc
       "--disable-libmpx" # requires libc
+    ] ++ lib.optionals targetPlatform.isS390 [
+      # without target libc headers, gcc for S390 is unable to
+      # detect the correct ctors/dtors style, so we must enable it
+      # explicitly:
+      "--enable-initfini-array"
     ] ++ lib.optionals crossMingw [
       "--with-headers=${lib.getDev libcCross}/include"
       "--with-gcc"
