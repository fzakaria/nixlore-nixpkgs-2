From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/27] musl: limit to Linux
Date: Wed, 13 Oct 2021 03:39:01 +0000
Message-ID: <141448.patch.d80a80402f3e@nixpkgs.nixlore.dev>
In-Reply-To: <141448@nixpkgs.nixlore.dev>
References: <141448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141448/commits/d80a80402f3ed6e0508f3d9acdf7d145cb7ec072
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/doubles.nix                 |  3 +--
 pkgs/os-specific/linux/musl/default.nix | 15 ++++++++++++++-
 2 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index c663d1cf0896..a639f2ec5eba 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -67,7 +67,7 @@ let
   filterDoubles = f: map parse.doubleFromSystem (lists.filter f allParsed);
 
 in {
-  inherit all;
+  inherit all filterDoubles;
 
   none = [];
 
@@ -76,7 +76,6 @@ in {
   x86           = filterDoubles predicates.isx86;
   i686          = filterDoubles predicates.isi686;
   x86_64        = filterDoubles predicates.isx86_64;
-  power         = filterDoubles predicates.isPower;
   mips          = filterDoubles predicates.isMips;
   mmix          = filterDoubles predicates.isMmix;
   riscv         = filterDoubles predicates.isRiscV;
diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
index 5b9a2652c269..69da144a68e6 100644
--- a/pkgs/os-specific/linux/musl/default.nix
+++ b/pkgs/os-specific/linux/musl/default.nix
@@ -148,7 +148,20 @@ stdenv.mkDerivation rec {
     changelog   = "https://git.musl-libc.org/cgit/musl/tree/WHATSNEW?h=v${version}";
     license     = licenses.mit;
     # See https://wiki.musl-libc.org/supported-platforms.html
-    platforms   = with platforms; x86 ++ arm ++ aarch64 ++ mips ++ power ++ or1k ++ s390 ++ riscv;
+    platforms   = platforms.filterDoubles (
+      double: with systems.inspect;
+        (isLinux double)
+        && (
+          (isx86 double)
+          || (isAarch32 double)
+          || (isAarch64 double)
+          || (isMips double)
+          || (isPower double)
+          || (isOr1k double)
+          || (isS390 double)
+          || ((isRiscV double) && (is64Bit double))
+        )
+    );
     maintainers = with maintainers; [ thoughtpolice dtzWill ];
   };
 }
