From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/27] musl: fail in eval for unsupported platforms
Date: Wed, 13 Oct 2021 03:38:59 +0000
Message-ID: <141448.patch.6a4def69104c@nixpkgs.nixlore.dev>
In-Reply-To: <141448@nixpkgs.nixlore.dev>
References: <141448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141448/commits/6a4def69104c99fe63525fe9385142b392b3a454
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/doubles.nix                 | 1 +
 pkgs/os-specific/linux/musl/default.nix | 3 ++-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index debfbad7dde6..a0d4bdddd4f2 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -76,6 +76,7 @@ in {
   x86           = filterDoubles predicates.isx86;
   i686          = filterDoubles predicates.isi686;
   x86_64        = filterDoubles predicates.isx86_64;
+  powerpc       = filterDoubles predicates.isPowerPC;
   mips          = filterDoubles predicates.isMips;
   mmix          = filterDoubles predicates.isMmix;
   riscv         = filterDoubles predicates.isRiscV;
diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
index f19c7ea7a44b..87c1f2aec60b 100644
--- a/pkgs/os-specific/linux/musl/default.nix
+++ b/pkgs/os-specific/linux/musl/default.nix
@@ -147,7 +147,8 @@ stdenv.mkDerivation rec {
     homepage    = "https://musl.libc.org/";
     changelog   = "https://git.musl-libc.org/cgit/musl/tree/WHATSNEW?h=v${version}";
     license     = licenses.mit;
-    platforms   = platforms.linux;
+    # See https://wiki.musl-libc.org/supported-platforms.html
+    platforms   = with platforms; x86 ++ arm ++ aarch64 ++ mips ++ powerpc ++ or1k ++ s390 ++ riscv;
     maintainers = with maintainers; [ thoughtpolice dtzWill ];
   };
 }
