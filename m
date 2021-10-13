From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/27] mips: fix powerpc eval
Date: Wed, 13 Oct 2021 03:39:00 +0000
Message-ID: <141448.patch.a2ecc8f26e64@nixpkgs.nixlore.dev>
In-Reply-To: <141448@nixpkgs.nixlore.dev>
References: <141448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141448/commits/a2ecc8f26e641ce40253838ff33561db8c2cdf12
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/doubles.nix                 | 2 +-
 pkgs/os-specific/linux/musl/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index a0d4bdddd4f2..c663d1cf0896 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -76,7 +76,7 @@ in {
   x86           = filterDoubles predicates.isx86;
   i686          = filterDoubles predicates.isi686;
   x86_64        = filterDoubles predicates.isx86_64;
-  powerpc       = filterDoubles predicates.isPowerPC;
+  power         = filterDoubles predicates.isPower;
   mips          = filterDoubles predicates.isMips;
   mmix          = filterDoubles predicates.isMmix;
   riscv         = filterDoubles predicates.isRiscV;
diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
index 87c1f2aec60b..5b9a2652c269 100644
--- a/pkgs/os-specific/linux/musl/default.nix
+++ b/pkgs/os-specific/linux/musl/default.nix
@@ -148,7 +148,7 @@ stdenv.mkDerivation rec {
     changelog   = "https://git.musl-libc.org/cgit/musl/tree/WHATSNEW?h=v${version}";
     license     = licenses.mit;
     # See https://wiki.musl-libc.org/supported-platforms.html
-    platforms   = with platforms; x86 ++ arm ++ aarch64 ++ mips ++ powerpc ++ or1k ++ s390 ++ riscv;
+    platforms   = with platforms; x86 ++ arm ++ aarch64 ++ mips ++ power ++ or1k ++ s390 ++ riscv;
     maintainers = with maintainers; [ thoughtpolice dtzWill ];
   };
 }
