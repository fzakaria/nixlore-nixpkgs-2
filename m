From: "Giulio De Pasquale" <depasquale+git@giugl.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Reintroduce GCC triple soft-link so that clang recognizes GCC's multilib install
Date: Sat, 02 Apr 2022 16:31:41 +0000
Message-ID: <166947.patch.f7a1d8cc6e59@nixpkgs.nixlore.dev>
In-Reply-To: <166947@nixpkgs.nixlore.dev>
References: <166947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166947/commits/f7a1d8cc6e5980028c02cf616082b263cbbc8253
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/multi-gcc-libs.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/llvm/multi-gcc-libs.nix b/pkgs/development/compilers/llvm/multi-gcc-libs.nix
index 70b31518d53c..a9d663a9a669 100644
--- a/pkgs/development/compilers/llvm/multi-gcc-libs.nix
+++ b/pkgs/development/compilers/llvm/multi-gcc-libs.nix
@@ -21,6 +21,8 @@ let
     mkdir -p $out/lib{,64}/gcc
     ln -s ${combine gcc64}/lib/gcc/* $out/lib64/gcc/
     ln -s ${combine gcc32}/lib/gcc/* $out/lib/gcc/
+    # needed to force clang to recognize GCC 32-bit installation
+    ln -s $out/lib/gcc/i686-unknown-linux-gnu $out/lib/gcc/i686-pc-linux-gnu
   '';
 
 in combine-gcc-libc
