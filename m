From: =?utf-8?q?Milan_P=C3=A4ssler?= <milan@petabyte.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustc: prevent SSE2 instructions in i686 output
Date: Fri, 09 Apr 2021 17:24:50 +0000
Message-ID: <118917.patch.ec6f1020e589@nixpkgs.nixlore.dev>
In-Reply-To: <118917@nixpkgs.nixlore.dev>
References: <118917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118917/commits/ec6f1020e58936aee71b15c44a40c3466b16e773
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/rustc.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 315fe7c0c6d1..32c779579d5d 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -125,6 +125,19 @@ in stdenv.mkDerivation rec {
 
     # Useful debugging parameter
     # export VERBOSE=1
+  '' +
+  # From Arch/Debian: prevent SSE2 instructions in i686 output.
+  # While the rest of the userspace is built for the P6 instruction set
+  # architecture (Pentium Pro and later), Rust arbitrarily redefines i686 to
+  # include SSE2 instructions as introduced by the P68 instruction set
+  # architecture (Pentium 4 and later). To be able to run NixOS i686-linux
+  # on all 686 processors, we have to tell Rust to exclude SSE2 instructions,
+  # as GCC does for the rest of userspace.
+  optionalString stdenv.targetPlatform.isx86_32 ''
+    substituteInPlace vendor/rustc-ap-rustc_target/src/spec/i686_unknown_linux_gnu.rs \
+      --replace "pentium4" "pentiumpro"
+    substituteInPlace compiler/rustc_target/src/spec/i686_unknown_linux_gnu.rs \
+      --replace "pentium4" "pentiumpro"
   '';
 
   # rustc unfortunately needs cmake to compile llvm-rt but doesn't
